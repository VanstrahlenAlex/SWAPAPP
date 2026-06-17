// SPDX-License-Identifier: MIT
pragma solidity ^0.8.35;

import "./interfaces/IV2Router02.sol";


contract SwappApp {

	address public V2Router02Address; 

	constructor(address V2Router02Address_) {
		V2Router02Address = V2Router02Address_;
	}

	function swapTokens() external {
		IV2Router02(V2Router02Address).swapExactTokensForTokens(amountIn, amountOutMin, path, to, deadline);
	}
}

