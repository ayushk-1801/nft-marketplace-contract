// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test, console} from "forge-std/Test.sol";
import {NFT} from "../src/NFT.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract NFTTest is Test {
    NFT public nft;
    string private constant URI = "ipfs://test_uri";
    address owner;

    function setUp() public {
        nft = new NFT("Ayush's NFT", "AYU");
        owner = address(this);
    }

    function test_Mint() public {
        nft.mint(owner, URI);

        assertEq(nft.balanceOf(owner), 1);
        assertEq(nft.ownerOf(0), owner);
    }

    function testFuzz_MintToUser(address user) public {
        vm.assume(user != address(0));

        nft.mint(user, URI);

        assertEq(nft.balanceOf(user), 1);
        assertEq(nft.ownerOf(0), user);
    }

    function test_RevertIf_MintCalledByNonOwner(address notTheOwner) public {
        vm.assume(notTheOwner != owner);

        vm.prank(notTheOwner);
        vm.expectRevert(
            abi.encodeWithSelector(
                Ownable.OwnableUnauthorizedAccount.selector,
                notTheOwner
            )
        );
        nft.mint(notTheOwner, URI);
    }
}
