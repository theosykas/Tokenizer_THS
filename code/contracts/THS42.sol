// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

// heritage OpenZeppelin est l'implementation profesionelle utilisé en PROD ( auditée et utiliser courrament )

// Ownable + onlyOwner : restreint une fonction a un admin

/// @title CrashRetry42
/// @notice Token ERC20 du projet , avec une supply plafonnée.
contract THS42 is ERC20 , Ownable {

	/// @dev Plafond absolut (constant)
	uint256 public constant MAX_SUPPLY = 1_000_000_0 * 10 ** 18;

	/// @param initialOwner address admin et destinataire de la supply initial
	/// @param initialSupply Supply initial en tokens entiers (e.g : 1000)
	constructor(address initialOwner, uint256 initialSupply)
		ERC20("THS42", "SKS")
		Ownable(initialOwner)
	{
		// Solidity 0.8 impose un abandon de trx en cas d'overflow / underflo

		// Conversion tokens entiers -> unités minimales pour pouvoir envoyer 1,5 par exemple et plus seulement des entiers
		uint256 supplyInBaseUnits = initialSupply * 10 ** decimals(); // 18 decimals "ETHERUM"
		require(supplyInBaseUnits <= MAX_SUPPLY, "Initial supply exceeds max supply"); // annule toute la transaction si la condition est fausse 
		_mint(initialOwner, supplyInBaseUnits);
	}

	/// @notice permet a seul l'admin de generer des tokens
	/// @param to Destinataire
	/// @param amount Montant en unités minimales (10^18 = 1 token).
	function mint(address to, uint256 amount) external onlyOwner {
		require(totalSupply() + amount <= MAX_SUPPLY, "Max supply exceeded");
		_mint(to, amount);
	}
}


// supply ou total spuuply == nombre de tokens qui existent 
// _mint(initialOwner, supplyInBaseUnits ) crée des tokens
//.        |
//.        ---> recveurs  |
//                         --> combien de token (unité decimales)

// quand on deploie sur remix IDE on deploiie en definissant initialSupply a 1000 donc 1000 jetons de CR42