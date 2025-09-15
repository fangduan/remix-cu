# pragma version ^0.4.0
# @license MIT

# Structs
struct Person:
    favorite_number: uint256
    name: String[100]

my_favorite_number: public(uint256)
list_of_numbers: public(uint256[5])
list_of_persons: public(Person[5])
name_to_number: public(HashMap[String[100], uint256])
index: public(uint256)
## Fixed-size List
#nums: public(uint256[10])
## Mapping
#myMap: public(HashMap[address, uint256])
#person: public(Person)

# Constructor
@deploy
def __init__():
    self.my_favorite_number = 42
    #self.nums[0] = 1
    #self.myMap[msg.sender] = 2
    #self.person.name = "vyper"
    #self.person.age = 56
    self.index = 0

    #p: Person = self.person
    #p.name = "Solidity"
    #p.age = 23

@external 
def store(new_number: uint256):
    self.my_favorite_number = new_number

@external 
@view
def retrieve() -> uint256:
    return self.my_favorite_number

@external
def add_person(name: String[100], favorite_number: uint256):
    self.list_of_numbers[self.index] = favorite_number
    new_person: Person = Person(favorite_number=favorite_number, name=name)
    self.list_of_persons[self.index] = new_person
    self.name_to_number[name] = favorite_number
    self.index = self.index + 1

