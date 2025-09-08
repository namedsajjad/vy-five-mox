from src import favorites_factory, favorites
from moccasin.boa_tools import VyperContract

def deploy_favorites() -> VyperContract:
    favorites_contract: VyperContract = favorites.deploy()
    return favorites_contract

def deploy_factory(favorites_contract: VyperContract):
    # Debug: Print original contract address
    print(f"Original Favorites Contract Address: {favorites_contract.address}")

    # Deploy factory with original contract address
    f_factory: VyperContract = favorites_factory.deploy(favorites_contract.address)
    print(f'Factory deployed at: {f_factory.address}')

    # Create favorites contract through factory
    f_factory.create_favorites_contract()

    # Retrieve the created contract address
    try:
        favorites_address: str = f_factory.list_of_favorites_contracts(0)
        print(f"Created Favorites Contract Address: {favorites_address}")

        # Instantiate the contract from the factory
        favorites_from_factory: VyperContract = favorites.at(favorites_address)
        print(f"Favorites From Factory Address: {favorites_from_factory.address}")

        # Direct store operation
        favorites_from_factory.store(77)
        print(f"Stored value is changed to {favorites_from_factory.retrieve()}")

        # Factory store operation - add error handling
        try:
            f_factory.store_from_factory(0, 10000000)
            print(f"New contract stored value via factory: {favorites_from_factory.retrieve()}")
        except Exception as e:
            print(f"Error in store_from_factory: {e}")

        # Compare original and factory contract values
        print(f"Old contract stored value: {favorites_contract.retrieve()}")

    except Exception as e:
        print(f"Error in deployment process: {e}")

def moccasin_main():
    favorites_contract = deploy_favorites()
    deploy_factory(favorites_contract)
