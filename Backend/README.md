# Fashion Search Backend — Setup & Run Guide

This backend consists of two services that must be started in order:

1. **Java (Spring Boot)** — REST API on port `8080`, manages MySQL catalog, serves product data and static images
2. **Python (FastAPI)** — REST API on port `8000`, handles AI detection (`/detect`) and visual search (`/search`)

---

## Prerequisites

| Requirement | Version |
|---|---|
| Java (JDK) | 17+ |
| Maven | 3.8+ |
| MySQL | 8.0+ |
| Python | 3.10+ |
| pip | latest |

---

## Step 1 — Set Up MySQL Database

1. Start your MySQL server.
2. Create the database (Liquibase will create all tables automatically on first Java startup):

```sql
CREATE DATABASE fashion_catalog CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

3. Verify the credentials match `Backend/Java/src/main/resources/application.yml`:

```yaml
datasource:
  url: jdbc:mysql://localhost:3306/fashion_catalog
  username: root
  password: MySQLAheHe2!
```

Update `application.yml` if your MySQL username/password differ.

---

## Step 1b — Add Product Images

The product catalog requires image files placed **directly** (flat, no subfolders) under:

```
Backend/Java/src/main/resources/static/images/products/
```

All `.jpg` files must be at this exact level — the database stores image URLs as:
```
/images/products/BlackMensShirt.jpg
/images/products/adidas-ultraboost-23.jpg
```

**If you have an `Images.zip`**, extract it so `.jpg` files land directly in the folder:

```powershell
# PowerShell — extract flat into the products folder
Expand-Archive -Path "Images.zip" -DestinationPath "Backend\Java\src\main\resources\static\images\products"
```

**Verify the structure is correct** (all `.jpg` directly inside `products/`, not in subfolders):
```
static/images/products/
  ├── BlackMensShirt.jpg       ✅ correct
  ├── adidas-ultraboost-23.jpg ✅ correct
  └── women/                   ❌ wrong — move files out of subfolders
        └── shirt.jpg
```

If files are nested in subfolders, move them out:
```powershell
# Move all .jpg files from any subfolder up to the products/ root
Get-ChildItem "Backend\Java\src\main\resources\static\images\products" -Recurse -Filter "*.jpg" |
  Where-Object { $_.DirectoryName -ne (Resolve-Path "Backend\Java\src\main\resources\static\images\products") } |
  Move-Item -Destination "Backend\Java\src\main\resources\static\images\products\"
```

> If images are not in the correct location, the catalog indexer will skip them with `404` errors and search results will be empty.

---

## Step 2 — Start the Java (Spring Boot) Service

```bash
cd Backend/Java
mvn spring-boot:run
```

**What happens on first startup:**
- Liquibase runs all pending changesets automatically
- Creates all tables (`product`, `category`, `brand`, `product_catalog`)
- Seeds categories, products, and product images into the database
- Server starts on **http://localhost:8080**

**Verify it's running:**
```
GET http://localhost:8080/api/catalog/all
```
Should return a JSON array of products.

> **Important:** Keep this service running. The Python service calls it to fetch product details.

---

## Step 3 — Configure the Python Service

1. Navigate to the Python directory:

```bash
cd Backend/Python
```

2. Copy the example env file and fill in your values:

```bash
cp .env.example .env
```

3. Edit `.env`:

```env
CHROMA_COLLECTION_NAME=fashion_catalog
CHROMA_PERSIST_DIRECTORY=./chroma_store
JAVA_CATALOG_SERVICE_URL=http://localhost:8080
CLIP_MODEL_NAME=openai/clip-vit-base-patch32
```

> `ANTHROPIC_API_KEY` is only needed if switching to Option A (Claude Vision) in `detect.py`. The default Option C (fine-tuned CLIP) does not require it.

---

## Step 4 — Install Python Dependencies

```bash
cd Backend/Python
pip install -r requirements.txt
```

> This installs FastAPI, CLIP (transformers + torch), ChromaDB, Anthropic SDK, and other dependencies. First install may take a few minutes due to PyTorch.

---

## Step 5 — Index the Product Catalog into ChromaDB

This is a one-time setup step (re-run whenever new products are added to the catalog).

**Make sure the Java service is running before this step.**

```bash
cd Backend/Python
python scripts/index_catalog.py
```

This will:
- Fetch all products from the Java service (`http://localhost:8080/api/catalog/all`)
- Download each product image
- Generate CLIP embeddings for every image
- Store embeddings in ChromaDB at `./chroma_store`

Expected output:
```
Loading CLIP model: openai/clip-vit-base-patch32
Fetching product catalog from Java service: http://localhost:8080/api/catalog/all
  Found N products to index
Indexing complete!
```

**To reset and reindex from scratch** (e.g. after adding many new products):
```bash
python scripts/index_catalog.py --reset
```

---

## Step 6 — Start the Python (FastAPI) Service

```bash
cd Backend/Python
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
```

Server starts on **http://localhost:8000**

**Verify it's running:**
```
GET http://localhost:8000/docs
```
Opens the interactive Swagger UI showing all available endpoints.

---

## Services Summary

| Service | Port | Start Command |
|---|---|---|
| Java (Spring Boot) | 8080 | `mvn spring-boot:run` from `Backend/Java/` |
| Python (FastAPI) | 8000 | `uvicorn app.main:app --port 8000 --reload` from `Backend/Python/` |

---

## API Endpoints

### Java Service (port 8080)

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/catalog/all` | Fetch all products (used by indexer) |
| GET | `/api/catalog/{id}` | Fetch single product by ID |
| GET | `/images/products/**` | Serve static product images |

### Python Service (port 8000)

| Method | Endpoint | Description |
|---|---|---|
| POST | `/detect` | Detect fashion items in an uploaded image |
| POST | `/search` | Find visually similar products by category |

---

## Fine-Tuning the CLIP Model (Optional but Recommended)

The app uses a fine-tuned CLIP model (`./models/clip-fashion-finetuned`) for both detection (`/detect`) and visual search (`/search`). Fine-tuning improves accuracy by training CLIP on your own catalog images.

### When to Fine-Tune

Run fine-tuning when:
- Setting up the project for the first time (model directory doesn't exist yet)
- You've added many new products and search accuracy has dropped
- Search returns wrong category results

Do **not** run on every startup — training takes hours.

### Step A — Prepare Training Images

Organize catalog images under `Backend/Python/data/catalog_images/` by gender and leaf category:

```
data/catalog_images/
  women/
    women_shirt/       ← women's shirt product photos
    women_tshirt/      ← women's t-shirt product photos
    women_pant/        ← women's trousers / jeans
    women_heels/       ← heels / court shoes
    women_footwear/    ← other women's footwear
    women_belt/        ← women's belts
    women_hat/         ← women's hats
  men/
    men_shirt/         ← men's shirts
    men_tshirt/        ← men's t-shirts
    men_pant/          ← men's trousers
    men_sneakers/      ← men's sneakers
    men_watch/         ← men's watches
    men_belt/          ← men's belts
    men_hat/           ← men's caps / hats
  kids/
    kids_clothing/     ← kids' clothing
    kids_footwear/     ← kids' shoes
    kids_accessories/  ← kids' accessories
```

Aim for **100–500+ images per folder**. Balanced folders produce best results.

> **Alternative:** Use a CSV file at `data/catalog.csv` with columns `image_path,description,category` for richer text descriptions during training.

### Step B — Run Fine-Tuning

```bash
cd Backend/Python
python scripts/finetune_clip.py
```

**With custom options:**
```bash
python scripts/finetune_clip.py --epochs 5 --batch-size 16 --data-dir ./data/catalog_images
```

| Argument | Default | Description |
|---|---|---|
| `--data-dir` | `./data/catalog_images` | Folder of training images organized by category |
| `--csv` | _(none)_ | Optional: path to `catalog.csv` with `image_path,description,category` columns |
| `--epochs` | `3` | Training passes through the full dataset (3–5 is usually enough) |
| `--batch-size` | `32` | Images per training step (reduce to `16` if GPU runs out of memory) |

**Expected output:**
```
Training device: cuda
Loading base model: openai/clip-vit-base-patch32
Trainable parameters: 7,340,032 / 151,277,313 (4.9%)
Total training samples: 2500
Starting fine-tuning: 3 epochs, batch size 32
  Epoch 1/3 | Batch 10/79 | Loss: 3.2541
  ...
Epoch 3 complete. Average loss: 1.0842
Saving fine-tuned model to: ./models/clip-fashion-finetuned
Fine-tuning complete!
```

> **GPU recommended.** Fine-tuning on CPU with thousands of images can take days. Google Colab (free tier) provides a GPU if you don't have one locally.

Fine-tuned model is saved to `./models/clip-fashion-finetuned/`.

### Step C — Re-Index the Catalog After Fine-Tuning

After fine-tuning, re-build ChromaDB embeddings using the new model:

```bash
cd Backend/Python
python scripts/index_catalog.py --reset
```

The `--reset` flag wipes the old embeddings (generated by the base model) and rebuilds with the fine-tuned model. This is required — old and new embeddings are not compatible.

### How the Fine-Tuned Model is Used

| Component | File | What it does |
|---|---|---|
| Detection (`/detect`) | `app/api/detect.py` → `vision_service_finetuned.py` | Classifies uploaded image into gender + category |
| Search (`/search`) | `app/services/embedding_service.py` | Generates query embedding for ChromaDB lookup |

Both automatically load `./models/clip-fashion-finetuned/` — no config change needed after fine-tuning.

---

## Re-indexing After Adding New Products

Whenever new product images are added to the Java static folder and seeded into MySQL, re-run the indexer so ChromaDB stays in sync:

```bash
cd Backend/Python
python scripts/index_catalog.py
```

Use `--reset` only if you want to wipe and rebuild all embeddings (e.g. after CLIP model fine-tuning).

---

## Troubleshooting

**Java fails to start — Liquibase error**
- Ensure MySQL is running and the `fashion_catalog` database exists
- Check credentials in `application.yml` match your MySQL setup

**Python fails — `anthropic_api_key` missing**
- Ensure `.env` file exists in `Backend/Python/` with `ANTHROPIC_API_KEY` set is using the Option A from detect API

**Search returns empty results**
- ChromaDB index may be empty or stale — re-run `python scripts/index_catalog.py`
- Ensure the Java service is running when the indexer runs

**Search returns wrong gender results (e.g. men's shirts for women query)**
- Re-run the indexer with `--reset` to rebuild with gender-aware categories:
  ```bash
  python scripts/index_catalog.py --reset
  ```
