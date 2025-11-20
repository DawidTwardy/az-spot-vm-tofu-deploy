# Przykład: Podstawowa sieć wirtualna z 3 podsieciami

Ten przykład demonstruje tworzenie podstawowej prywatnej sieci wirtualnej w Azure
z trzema podsieciami przy użyciu OpenTofu. Sieć wirtualna ma przestrzeń adresową
10.0.0.0/20 i zawiera trzy podsieci: 10.0.1.0/24, 10.0.2.0/24, 10.0.3.0/24.

## Architektura

* **Virtual Network**: `azpkbc-vnet` z przestrzenią 10.0.0.0/20
* **Podsieci**:
  - `subnet-a`: 10.0.1.0/24
  - `subnet-b`: 10.0.2.0/24
  - `subnet-c`: 10.0.3.0/24

## Wymagania wstępne

* OpenTofu >= 1.10
* Azure CLI zainstalowany i skonfigurowany (`az login`)
* Istniejąca Resource Group: `azpkbc-rg-advanced-labs`
* Storage Account dla backendu stanu Terraform

## Struktura projektu

```bash
.
├── data.tofu              # Źródła danych (Resource Group)
├── locals.tofu            # Zmienne lokalne
├── network.tofu           # Zasoby sieciowe (VNet, Subnets)
├── outputs.tofu           # Dane wyjściowe
├── variables.tofu         # Zmienne wejściowe
├── versions.tofu          # Konfiguracja OpenTofu i providerów
├── .pre-commit-config.yaml # Konfiguracja pre-commit
├── .terraform.lock.hcl    # Lock file providerów
└── README.md              # Ta dokumentacja
```

## Wdrażanie

```bash
# Ustaw ID subskrypcji
export ARM_SUBSCRIPTION_ID="<your-subscription-id>"

# Zaloguj się do Azure
az login

# Przejdź do katalogu projektu
cd src-lab/07_lab/examples/azpkbc-07a-vnet

# Inicjalizuj OpenTofu
tofu init

# Sprawdź plan
tofu plan

# Wdróż zasoby
tofu apply
```

## Dane wyjściowe

Po wdrożeniu dostępne są następujące outputy:

* `vnet_id` -- ID sieci wirtualnej
* `vnet_name` -- Nazwa sieci wirtualnej
* `subnet_ids` -- Mapa ID podsieci
* `subnet_names` -- Mapa nazw podsieci

## Czyszczenie

```bash
tofu destroy
```

## Użycie w laboratorium

Ten przykład jest używany w **Scenariuszu 1** laboratorium 7a jako podstawa
dla tworzenia infrastruktury sieciowej. Demonstruje podstawową konfigurację
sieci wirtualnej bez dodatkowych komponentów bezpieczeństwa czy routingu.
