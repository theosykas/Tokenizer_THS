ERC20 est la norme de token la plus rependu et utilisé . alimentant de nombreuses cryptomonaies notament . 

ERC20 est une norme global de la créations de token sur la BLOCKCHAIN Etherum, il permet d'unifier via des regles communes c'est une sorte de feuille de route permettant d'assurer un foncitionement unifié du comportement de n'importe quel token . 

ERC20 en unifiant la création de token permet de communiquer de manière transparente avec des wallet tel que MetaMask, des platefroemss d'echange et des applications (DAPP - decentralisées) . 


fonction ERC20 mandatory:

- totalSpuply() -> nombre total de token en circulation
- transfert() -> permet aux utilisateurs d'envoyer le token à une autre adress 
- allowance() -> permet l'envoie de token a une autre adress 
- banlanceOf() -> verifie combien de token l'utilisateur a encore le droit d'utiliser
- approve() -> 
- transerForm()


Solidity ne gère pas les nombres décimaux. Un token à 18 décimales stocke tout en plus petite unité

```
1 token = 1 * 10^18 unités
0,5 token = 5 * 10^17 unités
```

run & exec 

npm install @openzeppelin/contracts

Un token ERC20 est un smart contract qui tiens un registre de soldes (qui possède combien) et possède des fonctions standardisées permettant le deplacement 
