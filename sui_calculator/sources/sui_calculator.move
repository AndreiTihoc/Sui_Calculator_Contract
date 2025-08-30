module sui_calculator::sui_calculator{
    use sui::object;
    use sui::object::UID;
    use sui::tx_context;
    use sui::tx_context::TxContext;
    use sui::transfer;

    public struct Output has key, store {
        id: UID,
        result: u64,
    }

    public fun start(ctx: &mut TxContext) {
       let output = Output{
            id: object::new(ctx),
            result: 0,
        }; 

        transfer::public_transfer(output, tx_context::sender(ctx));  

    }

    public fun add(a: u64, b: u64, ctx: &mut TxContext) {
        let output = Output{
            id: object::new(ctx),
            result: a + b,
        };
        
        transfer::public_transfer(output, tx_context::sender(ctx));  
    }
    
    public fun sub(a: u64, b: u64, ctx: &mut TxContext) {
        let output = Output{
            id: object::new(ctx),
            result: a - b,
        };
        
        transfer::public_transfer(output, tx_context::sender(ctx)); 
    }

    public fun mul(a: u64, b: u64, ctx: &mut TxContext) {
        let output = Output{
            id: object::new(ctx),
            result: a * b,
        };
        
        transfer::public_transfer(output, tx_context::sender(ctx));
    }

    public fun div(a: u64, b: u64, ctx: &mut TxContext) {
        let output = Output{
            id: object::new(ctx),
            result: a / b,
        };
        
        transfer::public_transfer(output, tx_context::sender(ctx));
    }

}
