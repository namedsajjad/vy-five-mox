# @pragma 0.4.1
# @lisence MIT

from interfaces import i_favorites

orgFavContract: address
list_of_favorites_contracts: public(DynArray[address, 100])
    
@external
def create_favorites_contract():
    copyFavContract: address = create_copy_of(self.orgFavContract)
    self.list_of_favorites_contracts.append(copyFavContract)

# need contract address for interface and abi
@external
def store_from_factory(index: uint256, new_number:uint256):
    contract_address: address = self.list_of_favorites_contracts[index]
    contract: i_favorites = i_favorites(contract_address)
    extcall contract.store(new_number)


@deploy
def __init__(orgFavContract: address):
    self.orgFavContract = orgFavContract