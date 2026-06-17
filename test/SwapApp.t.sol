// SPDX-License-Identifier: MIT
pragma solidity ^0.8.35;

import "forge-std/Test.sol";
import "../src/SwapApp.sol";

contract SwapAppTest is Test {
	SwapApp app;
	address uniswapV2SwappRouterAddress = 0x7a250d5630B4cF539739dF2C5dAcb4c659F2488D;

	function setUp() public {
		app = new SwapApp(uniswapV2SwappRouterAddress);
	}

	function testHasBeenDeployedCorrectly() public view {
		
		assert(app.V2Router02Address() == uniswapV2SwappRouterAddress);
	}
	
}


//Desde junio empecé a deducir que eso pasaría 