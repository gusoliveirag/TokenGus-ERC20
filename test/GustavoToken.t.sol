// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import {GustavoToken} from "../src/GustavoToken.sol"; 

contract GustavoTokenTest is Test {
    GustavoToken public token;
    uint256 private constant INITIAL_SUPPLY = 10_000_000 * 10 ** 18;
    
    // Endereços que usaremos para simular
    address public deployer = address(0xBEEF);
    address public receiver = address(0xCAFE); 
    address public hacker = address(0xDEAD); // Hacker, com saldo ZERO

    function setUp() public {
        vm.prank(deployer); // Simula que a conta 0xBEEF fez o deploy (é o dono)
        token = new GustavoToken();
    }

    // TESTE 1: Verifica se o supply total é o esperado.
    function testInitialSupply() public {
        assertEq(token.totalSupply(), INITIAL_SUPPLY);
    }

    // TESTE 2: Verifica se o dono (deployer) recebeu o supply inicial.
    function testDeployerRecebeuTokens() public {
        assertEq(token.balanceOf(deployer), INITIAL_SUPPLY);
    }

    // TESTE 3: Verifica se a transferência de tokens funciona (PASS).
    function testTransferenciaBemSucedida() public {
        uint256 amount = 1_000 * 10 ** 18; // 1.000 tokens

        // O Dono (0xBEEF) transfere 1.000 tokens
        vm.prank(deployer);
        token.transfer(receiver, amount);

        // CQ 1: O receiver (0xCAFE) deve ter 1.000 tokens.
        assertEq(token.balanceOf(receiver), amount);
        
        // CQ 2: O Dono (0xBEEF) deve ter o saldo restante
        uint256 expectedBalance = INITIAL_SUPPLY - amount;
        assertEq(token.balanceOf(deployer), expectedBalance);
    }
    
// TESTE 4: Verifica se um usuário TENTA transferir mais do que tem
    function testTransferenciaDeSaldoInsuficiente() public {
        uint256 bigAmount = 100 * 10 ** 18; // 100 tokens

        // O comando de segurança "Coringa": Esperamos QUALQUER erro.
        // Isso resolve o problema de compatibilidade de versões.
        vm.expectRevert();
        
        // Simula o Hacker tentando transferir
        vm.prank(hacker);
        token.transfer(receiver, bigAmount);
    }
        
        // O teste passa se o require for disparado corretamente.
    }
