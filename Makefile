-include .env
run-test:; forge test --fork-url $(SEPOLIA_RPC_URL)