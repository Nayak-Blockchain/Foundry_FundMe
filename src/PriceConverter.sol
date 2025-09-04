// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

library PriceConverter {
    function getPrice(AggregatorV3Interface pricefeed) internal view returns (uint256) {
        (, int256 answer, , , ) = pricefeed.latestRoundData();
        // ETH/USD rate in 18 decimals
        return uint256(answer * 1e10);
    }

    function getConversionRate(uint256 ethAmount, AggregatorV3Interface pricefeed) internal view returns (uint256) {
        uint256 ethPrice = getPrice(pricefeed);
        return (ethPrice * ethAmount) / 1e18;
    }
}
