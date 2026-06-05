// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.18;
import {OurToken} from "../src/OurToken.sol";
import {Script} from "forge-std/Script.sol";
contract DeployOurToken is Script {
    uint256 public constant INITIAL_SUPPLY = 1000 ether;
    function run() external returns (OurToken) {
        
        vm.startBroadcast();
        OurToken ourTok = new OurToken(INITIAL_SUPPLY);
        vm.stopBroadcast();
        return ourTok;
    }
}