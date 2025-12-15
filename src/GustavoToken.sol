// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Importa a biblioteca de Token ERC-20 segura da OpenZeppelin
import {ERC20} from "openzeppelin-contracts/contracts/token/ERC20/ERC20.sol";

// ERC20(nome, simbolo)
contract GustavoToken is ERC20 {
    // Variável que armazena o supply (o total de tokens que existirá)
    uint256 private constant INITIAL_SUPPLY = 10_000_000 * 10 ** 18; // 10 milhões de tokens

    // O construtor é executado APENAS UMA VEZ no deploy
    constructor() ERC20("Gustavo Token", "GUS") {
        // Mint é o termo técnico para "criar" ou "cunhar" tokens
        // Aqui, a carteira que fez o deploy (msg.sender) recebe todos os 10 milhões de tokens.
        _mint(msg.sender, INITIAL_SUPPLY);
    }
}