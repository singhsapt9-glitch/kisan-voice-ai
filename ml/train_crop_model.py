"""
Kisan Voice AI: Crop Recommendation, Random Forest ਸਿਖਲਾਈ।

ਇਹ ਸਕ੍ਰਿਪਟ:
1) Crop_recommendation.csv ਪੜ੍ਹਦੀ ਹੈ (Kaggle ਤੋਂ)
2) ਸਿਰਫ਼ 5 ਇਨਪੁੱਟ (N, P, K, temperature, rainfall) 'ਤੇ Random Forest ਸਿਖਾਉਂਦੀ ਹੈ
   (ਤੁਹਾਡੀ ਐਪ ਵਿੱਚ ਨਮੀ ਅਤੇ pH ਨਹੀਂ ਹਨ)
3) ਸ਼ੁੱਧਤਾ ਦੀ ਰਿਪੋਰਟ ਅਤੇ ਮਹੱਤਵ ਦਾ ਚਾਰਟ ਬਣਾਉਂਦੀ ਹੈ
4) ਸਾਰੇ ਦਰੱਖ਼ਤ JSON ਵਿੱਚ ਬਰਾਮਦ ਕਰਦੀ ਹੈ, ਜੋ Dart ਸਰਵਰ ਪੜ੍ਹੇਗਾ
5) ਆਪਣੇ ਆਪ ਜਾਂਚਦੀ ਹੈ ਕਿ JSON ਵਾਲੀ ਭਵਿੱਖਬਾਣੀ sklearn ਨਾਲ ਮਿਲਦੀ ਹੈ

ਚਲਾਉਣ ਲਈ (ml ਫੋਲਡਰ ਵਿੱਚ):  python train_crop_model.py
"""

import json
import shutil
from pathlib import Path

import matplotlib

matplotlib.use("Agg")  # ਬਿਨਾਂ ਸਕਰੀਨ ਦੇ PNG ਬਣਾਉਣ ਲਈ
import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
from sklearn.ensemble import RandomForestClassifier
from sklearn.metrics import accuracy_score, classification_report
from sklearn.model_selection import cross_val_score, train_test_split

HERE = Path(__file__).parent
CSV_PATH = HERE / "Crop_recommendation.csv"
OUT_DIR = HERE / "output"
SERVER_ASSETS = HERE.parent / "kisan_voice_ai_server" / "assets"

# ਇਸ ਕ੍ਰਮ ਵਿੱਚ ਹੀ Dart ਸਰਵਰ ਇਨਪੁੱਟ ਦੇਵੇਗਾ। ਕ੍ਰਮ ਨਾ ਬਦਲਣਾ।
FEATURES = ["N", "P", "K", "temperature", "rainfall"]
LABEL = "label"

N_TREES = 50      # ਘੱਟ ਦਰੱਖ਼ਤ = ਛੋਟੀ JSON ਫਾਈਲ
MAX_DEPTH = 12
SEED = 42


def load_data() -> pd.DataFrame:
    if not CSV_PATH.exists():
        raise SystemExit(
            f"CSV not found: {CSV_PATH}\n"
            "Download Crop_recommendation.csv from Kaggle and put it in the ml/ folder."
        )
    df = pd.read_csv(CSV_PATH)
    missing = [c for c in FEATURES + [LABEL] if c not in df.columns]
    if missing:
        raise SystemExit(f"Missing columns in CSV: {missing}. Found: {list(df.columns)}")
    df = df.dropna(subset=FEATURES + [LABEL])
    return df


def export_tree(estimator) -> dict:
    """ਇੱਕ ਦਰੱਖ਼ਤ ਨੂੰ ਸਾਦੇ ਅਰੇਆਂ ਵਿੱਚ ਬਦਲਦਾ ਹੈ।
    f: ਕਿਸ ਇਨਪੁੱਟ 'ਤੇ ਸਵਾਲ (-1 = ਪੱਤਾ), t: ਸੀਮਾ,
    l/r: ਖੱਬਾ/ਸੱਜਾ ਬੱਚਾ, v: ਪੱਤੇ 'ਤੇ ਹਰ ਫਸਲ ਦੀ ਸੰਭਾਵਨਾ।
    ਨਿਯਮ: x[f] <= t ਹੋਵੇ ਤਾਂ ਖੱਬੇ ਜਾਓ, ਨਹੀਂ ਤਾਂ ਸੱਜੇ।"""
    t = estimator.tree_
    value = t.value[:, 0, :]
    probs = value / value.sum(axis=1, keepdims=True)
    is_leaf = t.children_left == -1

    return {
        "f": [-1 if is_leaf[i] else int(t.feature[i]) for i in range(t.node_count)],
        "t": [0.0 if is_leaf[i] else round(float(t.threshold[i]), 6) for i in range(t.node_count)],
        "l": [int(x) for x in t.children_left],
        "r": [int(x) for x in t.children_right],
        "v": [
            [round(float(p), 3) for p in probs[i]] if is_leaf[i] else None
            for i in range(t.node_count)
        ],
    }


def predict_from_json(model: dict, x) -> np.ndarray:
    """Dart ਵਾਲੇ ਕੋਡ ਦੀ ਹੂ-ਬ-ਹੂ ਨਕਲ: ਹਰ ਦਰੱਖ਼ਤ ਵਿੱਚ ਚੱਲੋ, ਸੰਭਾਵਨਾਵਾਂ ਦਾ ਔਸਤ ਲਓ।"""
    total = np.zeros(len(model["classes"]))
    for tree in model["trees"]:
        node = 0
        while tree["f"][node] != -1:
            node = tree["l"][node] if x[tree["f"][node]] <= tree["t"][node] else tree["r"][node]
        total += np.array(tree["v"][node])
    return total / len(model["trees"])


def main() -> None:
    df = load_data()
    X = df[FEATURES].to_numpy(dtype=np.float32)
    y = df[LABEL].to_numpy()

    print(f"Rows: {len(df)} | Crops: {df[LABEL].nunique()}")
    print("Crops in dataset:", ", ".join(sorted(df[LABEL].unique())))

    X_train, X_test, y_train, y_test = train_test_split(
        X, y, test_size=0.2, random_state=SEED, stratify=y
    )

    rf = RandomForestClassifier(
        n_estimators=N_TREES, max_depth=MAX_DEPTH, random_state=SEED, n_jobs=-1
    )
    rf.fit(X_train, y_train)

    pred = rf.predict(X_test)
    acc = accuracy_score(y_test, pred)
    cv = cross_val_score(
        RandomForestClassifier(n_estimators=N_TREES, max_depth=MAX_DEPTH, random_state=SEED, n_jobs=-1),
        X, y, cv=5,
    )
    report = classification_report(y_test, pred, output_dict=True, zero_division=0)

    print(f"\nTest accuracy (20% held out): {acc:.4f}")
    print(f"5-fold cross-validation: {cv.mean():.4f} +/- {cv.std():.4f}")

    ranges = {
        f: {"min": float(df[f].min()), "max": float(df[f].max())} for f in FEATURES
    }
    print("\nFeature ranges in the dataset (paste these to me):")
    for f, r in ranges.items():
        print(f"  {f}: {r['min']} to {r['max']}")

    importances = dict(zip(FEATURES, [round(float(v), 4) for v in rf.feature_importances_]))
    print("\nFeature importance:", importances)

    OUT_DIR.mkdir(exist_ok=True)

    # --- ਚਾਰਟ (PPT / README ਲਈ) ---
    order = np.argsort(rf.feature_importances_)
    plt.figure(figsize=(7, 4))
    plt.barh([FEATURES[i] for i in order], rf.feature_importances_[order], color="#2E7D32")
    plt.xlabel("Importance")
    plt.title(f"Crop model: feature importance (test accuracy {acc * 100:.1f}%)")
    plt.tight_layout()
    plt.savefig(OUT_DIR / "feature_importance.png", dpi=150)
    plt.close()

    # --- ਮਾਡਲ ਬਰਾਮਦ ---
    model = {
        "features": FEATURES,
        "classes": [str(c) for c in rf.classes_],
        "ranges": ranges,
        "trees": [export_tree(e) for e in rf.estimators_],
    }
    model_path = OUT_DIR / "crop_forest.json"
    model_path.write_text(json.dumps(model, separators=(",", ":")), encoding="utf-8")
    print(f"\nModel saved: {model_path} ({model_path.stat().st_size / 1024:.0f} KB)")

    # --- ਜਾਂਚ: JSON ਵਾਲੀ ਭਵਿੱਖਬਾਣੀ = sklearn ਵਾਲੀ? ---
    sk_proba = rf.predict_proba(X_test)
    agree = 0
    for i in range(len(X_test)):
        mine = predict_from_json(model, [float(v) for v in X_test[i]])
        if int(np.argmax(mine)) == int(np.argmax(sk_proba[i])):
            agree += 1
    agreement = agree / len(X_test)
    print(f"JSON vs sklearn top-1 agreement: {agreement * 100:.2f}% ({agree}/{len(X_test)})")
    if agreement < 0.99:
        print("WARNING: agreement below 99%. Tell me before moving on.")

    # --- Dart ਦੀ ਜਾਂਚ ਲਈ ਕੁਝ ਨਮੂਨੇ ---
    cases = []
    for i in range(6):
        probs = predict_from_json(model, [float(v) for v in X_test[i]])
        top = int(np.argmax(probs))
        cases.append({
            "input": [float(v) for v in X_test[i]],
            "top_crop": model["classes"][top],
            "top_prob": round(float(probs[top]), 3),
        })
    (OUT_DIR / "test_cases.json").write_text(json.dumps(cases, indent=2), encoding="utf-8")

    # --- ਮੈਟ੍ਰਿਕਸ ---
    metrics = {
        "rows": int(len(df)),
        "crops": int(df[LABEL].nunique()),
        "train_rows": int(len(X_train)),
        "test_rows": int(len(X_test)),
        "test_accuracy": round(float(acc), 4),
        "cv_mean": round(float(cv.mean()), 4),
        "cv_std": round(float(cv.std()), 4),
        "json_vs_sklearn_agreement": round(float(agreement), 4),
        "n_trees": N_TREES,
        "max_depth": MAX_DEPTH,
        "feature_importance": importances,
        "feature_ranges": ranges,
        "per_crop": {k: v for k, v in report.items() if k in model["classes"]},
    }
    (OUT_DIR / "metrics.json").write_text(json.dumps(metrics, indent=2), encoding="utf-8")

    # --- ਸਰਵਰ ਦੇ assets ਵਿੱਚ ਕਾਪੀ ---
    if SERVER_ASSETS.parent.exists():
        SERVER_ASSETS.mkdir(exist_ok=True)
        shutil.copy(model_path, SERVER_ASSETS / "crop_forest.json")
        print(f"Copied to: {SERVER_ASSETS / 'crop_forest.json'}")
    else:
        print("Server folder not found. Copy output/crop_forest.json to "
              "kisan_voice_ai_server/assets/ by hand.")


if __name__ == "__main__":
    main()