// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Pausable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract SpaceChain is ERC20, ERC20Pausable, Ownable {
    uint256 public constant INITIAL_SUPPLY = 110_000_000 * 10 ** 18;
    uint256 public constant TAX_BPS = 5; // 0.05%
    uint256 public constant BPS_DENOMINATOR = 10_000;

    address public constant TAX_WALLET =
        0x218210f1dc6076Af0A7fD049d5915f623FAffbF7;

    constructor(address initialOwner)
        ERC20("Space Chain", "SPX")
        Ownable(initialOwner)
    {
        _mint(initialOwner, INITIAL_SUPPLY);
    }

    function pause() external onlyOwner {
        _pause();
    }

    function unpause() external onlyOwner {
        _unpause();
    }

    function _update(
        address from,
        address to,
        uint256 value
    ) internal override(ERC20, ERC20Pausable) {
        // No tax on minting, burning, or transfers involving the tax wallet.
        if (
            from == address(0) ||
            to == address(0) ||
            from == TAX_WALLET ||
            to == TAX_WALLET
        ) {
            super._update(from, to, value);
            return;
        }

        uint256 tax = (value * TAX_BPS) / BPS_DENOMINATOR;

        if (tax > 0) {
            super._update(from, TAX_WALLET, tax);
        }

        super._update(from, to, value - tax);
    }
}