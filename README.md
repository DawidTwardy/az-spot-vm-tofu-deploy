# Zaawansowana Maszyna Wirtualna Linux (Spot, Cloud-init)

Ten projekt przedstawia wdrożenie maszyny wirtualnej **Linux (Debian 12)** w Microsoft Azure z wykorzystaniem **OpenTofu**. Konfiguracja obejmuje:

* **Optymalizację kosztów** dzięki użyciu **Instancji Spot** (`priority = "Spot"`).
* Automatyczną konfigurację systemu oraz instalację oprogramowania (Nginx, Docker, Azure CLI, montowanie dysku danych) za pomocą **cloud-init**.
* Użycie **Strefy Dostępności (AZ)** — Public IP i Dyski znajdują się w **Strefie 2**.
* Wykorzystanie istniejącej infrastruktury sieciowej z Laboratorium 7 (VNet/Subnet).

---

## 🏗 Architektura

* **Maszyna Wirtualna**: `azpkbc-lab07b-vm-vm`
* **Typ instancji**: Spot — `Standard_D2d_v4`
* **System operacyjny**: Debian 12
* **Dysk danych**: 16 GB (Standard_LRS, warunkowe tworzenie)
* **Inicjalizacja**: plik `cloud-init.yml`
* **Strefa Dostępności**: 2

---

## 🔧 Wymagania wstępne

* **OpenTofu** ≥ 1.10
* **Azure CLI** skonfigurowane (`az login`)
* Istniejąca **Resource Group**: `azpkbc-rg-basic-labs`
* Istniejąca **Sieć Wirtualna**: `azpkbc-vnet`
* Istniejąca **Podsieć**: `subnet-a`
* Klucz publiczny SSH w lokalizacji:
  `~/.ssh/id_ed25519_az`

---

## 📁 Struktura projektu

```bash
.
├── compute.tofu           # Definicja VM: Spot, Debian 12, cloud-init
├── data.tofu              # Źródła danych: Resource Group, VNet, Subnet
├── locals.tofu            # Zmienne lokalne
├── network.tofu           # Public IP (AZ), NSG, Network Interface
├── storage.tofu           # Dysk danych 16GB + dołączenie (warunkowe)
├── outputs.tofu           # Outputy: IP, SSH, ID dysku
├── variables.tofu         # Zmienne wejściowe
├── versions.tofu          # Providerzy i wymagania OpenTofu
└── cloud-init.yml         # Skrypt konfiguracji systemu
```

---

## 🚀 Wdrażanie

> **Uwaga:** Zmiany takie jak rozmiar VM, priorytet Spot lub obraz systemu spowodują **zniszczenie i ponowne utworzenie** maszyny (ok. 5 minut).

```bash
# Ustaw ID subskrypcji
export ARM_SUBSCRIPTION_ID="<your-subscription-id>"

# Logowanie do Azure
az login

# Przejście do katalogu projektu
cd lab-07a-DawidTwardy/lab-07b-vm/

# Inicjalizacja OpenTofu
tofu init

# Podgląd planu (zwykle 4–5 zasobów do przeutworzenia)
tofu plan

# Wdrażanie zasobów
tofu apply
```

---

## 📤 Dane wyjściowe (Outputs)

Po pomyślnym wdrożeniu dostępne będą:

* **vm_public_ip** — Publiczny adres IP maszyny
* **vm_private_ip** — Prywatny adres IP maszyny
* **ssh_command** — Gotowa komenda SSH
* **data_disk_id** — ID dysku danych (jeśli utworzony)

---

## 🧹 Czyszczenie środowiska

```bash
tofu destroy
```

---

## 📚 Informacje dodatkowe

Projekt jest przygotowany z myślą o pracy laboratoryjnej i demonstruje:

* poprawne wykorzystanie instancji Spot,
* automatyczną konfigurację systemu przez cloud-init,
* modularną strukturę OpenTofu,
* działanie zasobów zależnych (warunkowy dysk danych, strefy dostępności).
