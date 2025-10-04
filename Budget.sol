// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract Budget {

    bool lockedIn = false;
    uint256 amount = 0;
    uint256[3] authorized = [0, 0, 0];
    address private owner;
    address private vpres;
    address private secretary;

    event OwnerChanged (address oldOwner, address newOwner);
    event VPresChanged (address oldVPres, address newVPres);
    event SecretaryChanged (address oldSec, address newSec);

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }

    modifier notSigned(bool signNum) {
        require(signNum, "Not enough signature!");
        _;
    }

    modifier onlyAuthorized() {
        require(msg.sender == owner || msg.sender == vpres || msg.sender == secretary, "Only Authorized Persons can call this function");
        _;
    }

    function setOwner(address newOwner) public onlyOwner {
        owner = newOwner;
        emit OwnerChanged(address(0), owner);
    }

    function setVPres(address newVPres) public onlyOwner {
        vpres = newVPres;
        emit VPresChanged(address(0), vpres);
    }

    function setSec(address newSec) public onlyOwner {
        secretary = newSec;
        emit SecretaryChanged(address(0), secretary);
    }

    function sign() public onlyAuthorized {
        if (msg.sender == owner) {
            authorized[0] = 1;
        } else if (msg.sender == vpres) {
            authorized[1] = 1;
        } else if (msg.sender == secretary) {
            authorized[2] = 1;
        }

        check();
    }

    function check() public {

        for (uint256 i = 0; i < 3; i++) 
        {
            if (authorized[i] == 1) {
                lockedIn = true;
            } else {
                lockedIn = false;

                break;
            }
        }
    }

    function store(uint256 num) public notSigned(lockedIn) {
        if (lockedIn) {
            amount = num;
        }
    }

    /**
     * @dev Return value 
     * @return value of 'number'
     */
    function retrieve() public view returns (uint256){
        return amount;
    }
}
