# Full-Stack API ve Test Otomasyon Projesi

Bu proje, bir Next.js/React arayüzü ile Ruby on Rails (API Only) backend'i arasında iletişim kuran, 5 model ilişkisini yöneten ve BDD/TDD standartlarında test edilmiş bir uygulamadır.

## 🚀 Proje Yapısı ve Başarımlar

* **5 Model İlişkisi:** Hocamızın istediği tüm ilişkiler (`User`, `Post`, `Comment`, `Tag`, `PostTag`) kurulmuştur.
* **Backend TDD Kanıtı:** RSpec ile API controller testleri manuel kurulum yapılarak başarıyla çalıştırılmıştır.
* **Frontend BDD Kanıtı:** Cypress ve Cucumber ile yazılan senaryolar, Silme (Delete) özelliğini test ederek başarılı sonuç vermiştir.

## ⚙️ Kurulum ve Çalıştırma Adımları

Proje, iki ayrı sunucuda çalışmaktadır: Backend (Port 3000) ve Frontend (Port 3001).

### A. Backend (Ruby on Rails API) Kurulumu

1.  **Backend Klasörüne Girin:**
    ```bash
    cd hello_api
    ```
2.  **Gerekli Gem'leri Yükleyin:**
    ```bash
    bundle install
    ```
3.  **Veritabanını Hazırlayın:**
    *Proje varsayılan olarak **SQLite3** kullanmaktadır.*
    ```bash
    rails db:migrate
    # (Veritabanını örnek verilerle doldurmak isterseniz: rails db:seed)
    ```
4.  **Backend Sunucusunu Başlatın:**
    *Bu terminali açık bırakın.*
    ```bash
    rails s
    ```

### B. Frontend (Next.js/React) Kurulumu

1.  **Frontend Klasörüne Girin:**
    ```bash
    cd frontend_odev 
    ```
2.  **Gerekli Node Paketlerini Yükleyin:**
    ```bash
    npm install
    ```
3.  **Frontend Sunucusunu Başlatın:**
    *Backend ile çakışmaması için 3001 portunda çalıştırılmalıdır.*
    ```bash
    npm run dev -- -H 127.0.0.1 -p 3001
    ```
4.  Tarayıcınızı açın ve uygulamaya erişin: **`http://localhost:3001`**

## 🧪 Test Süitlerini Çalıştırma

### 1. Backend TDD (RSpec) Testleri

Backend'in API controller'larının doğru çalıştığını kanıtlar.

```bash
# hello_api klasöründeyken
# Tüm RSpec testlerini çalıştırmak için:
bundle exec rspec 
# Veya sadece post testini çalıştırmak için:
bundle exec rspec spec/requests/posts_spec.rb