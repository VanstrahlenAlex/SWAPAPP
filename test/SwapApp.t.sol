// SPDX-License-Identifier: MIT
pragma solidity ^0.8.35;

import "forge-std/Test.sol";
import "../src/SwapApp.sol";

contract SwapAppTest is Test {
	SwapApp app;
	address uniswapV2SwappRouterAddress = 0x7a250d5630B4cF539739dF2C5dAcb4c659F2488D;
	address user = 0x18044F73f2b15997753B877E7C64C8E2f6CE64b5; //Address with USDT Arbitrum Mainnet 
	address USDT = 0xFd086bC7CD5C481DCC9C85ebE478A1C0b69FCbb9; // USDT address in Arbitrum Mainnet 
	address DAI = 0xDA10009cBd5D07dd0CeCc66161FC93D7c9000da1; // DAI address in Arbitrum Mainnet

	function setUp() public {
		app = new SwapApp(uniswapV2SwappRouterAddress);
	}

	function testHasBeenDeployedCorrectly() public view {
		
		assert(app.V2Router02Address() == uniswapV2SwappRouterAddress);
	}

	function testSwapTokensCorrectly() public {
		vm.startPrank(user);
		uint256 amountIn = 5 * 1e6;
		uint256 amountOutMin = 4 * 1e18;
		IERC20(USDT).approve(address(app), amountIn);
		uint256 deadline = 1782188836 + 1000000000;
		address[] memory path = new address[](2);
		path[0] = USDT;
		path[1] = DAI;

		uint256 usdtBalanceBefore = IERC20(USDT).balanceOf(user);
		uint256 daiBalanceBefore = IERC20(DAI).balanceOf(user);
		app.swapTokens(amountIn, amountOutMin, path, deadline);
		uint256 usdtBalanceAfter = IERC20(USDT).balanceOf(user);
		uint256 daiBalanceAfter = IERC20(DAI).balanceOf(user);

		//Comparaciones
		assert(usdtBalanceAfter == usdtBalanceBefore - amountIn);
		assert(daiBalanceAfter > daiBalanceBefore);

		vm.stopPrank();
	}
	
}


//Desde junio empecé a deducir que eso pasaría 