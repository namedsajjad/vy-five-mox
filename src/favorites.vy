# pragma version ^0.4.0
# @lisence MIT

my_fav_num: int256
list_of_nums: public(int256[5])
index: uint256

@external
def store(new_number: int256):
    # changing fav number
    self.my_fav_num = new_number

@external
@view
def retrieve() -> int256:
    # to view the number in favorite number same as being public
    return self.my_fav_num

@external
@view
def multiply_by10() -> int256:
    # just multiply it to view with no gas cost
    return self.my_fav_num * 10

@external
def store2list():
    self.list_of_nums[self.index] = self.my_fav_num
    self.index = self.index + 1

# with structure
struct Person:
    add: address
    name: String[100]
    favorite_number: uint256

list_of_persons: public(Person[5])
persons_index : uint256

@external
def add2person(name: String[100], favorite_number: uint256):
    assert name != "", "Name cannot be empty"
    assert msg.sender != empty(address), "Invalid sender address"
    new_person: Person = Person(
        add=msg.sender,
        name=name,
        favorite_number=favorite_number
    )
    assert self.persons_index < 5, "Array out of bounds"  # Assuming fixed-size array
    self.list_of_persons[self.persons_index] = new_person
    self.persons_index += 1

@external
@view
def publicAddress() -> address:
    senderPublicAdd: address = msg.sender
    return senderPublicAdd

@deploy
def __init__():
    # Constractor will run after deploy
    self.my_fav_num = -1
    self.index = 0
    self.persons_index = 0