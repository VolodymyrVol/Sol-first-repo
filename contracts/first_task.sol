// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

library ArrayLib {
    function indexOf(uint256[] storage arr, uint256 value) internal view returns (int256) {
        for (uint256 i = 0; i < arr.length; i++) {
            if (arr[i] == value) return int256(i);
        }
        return -1;
    }
    
    function sort(uint256[] storage arr) internal {
        uint256 n = arr.length;
        for (uint256 i = 0; i < n - 1; i++) {
            for (uint256 j = 0; j < n - i - 1; j++) {
                if (arr[j] > arr[j + 1]) {
                    (arr[j], arr[j + 1]) = (arr[j + 1], arr[j]);
                }
            }
        }
    }
    
    function remove(uint256[] storage arr, uint256 index) internal {
        require(index < arr.length, "Index out of bounds");
        arr[index] = arr[arr.length - 1];
        arr.pop(); 
    }
}

contract ArrayUtils {
    using ArrayLib for uint256[];
    uint256[] public numbers;
    
    function add(uint256 num) public {
        numbers.push(num);
    }
    
    function find(uint256 value) public view returns (int256) {
        return numbers.indexOf(value);
    }
    
    function sortArray() public {
        numbers.sort();
    }
    
    function removeAt(uint256 index) public {
        numbers.remove(index);
    }

    function getAll() public view returns (uint256[] memory) {
        return numbers;
    }
}