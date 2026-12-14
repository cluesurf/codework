HEAP_ADDR_0:    
BYTE_72:   	  	   
VM_STORE:		 HEAP_ADDR_1:   	
BYTE_101:   		  	 	
VM_STORE:		 HEAP_ADDR_2:   	 
BYTE_108:   		 		  
VM_STORE:		 HEAP_ADDR_3:   		
BYTE_108:   		 		  
VM_STORE:		 HEAP_ADDR_4:   	  
BYTE_111:   		 				
VM_STORE:		 HEAP_ADDR_5:   	 	
BYTE_44:   	 		  
VM_STORE:		 HEAP_ADDR_6:   		 
BYTE_32:   	     
VM_STORE:		 HEAP_ADDR_7:   			
BYTE_65:   	     	
VM_STORE:		 HEAP_ADDR_8:   	   
BYTE_100:   		  	  
VM_STORE:		 HEAP_ADDR_9:   	  	
BYTE_97:   		    	
VM_STORE:		 HEAP_ADDR_10:   	 	 
BYTE_33:   	    	
VM_STORE:		 HEAP_ADDR_11:   	 		
BYTE_10:   	 	 
VM_STORE:		 HEAP_ADDR_12:   		  
BYTE_0:    
VM_STORE:		 VM_PTR_0:    
MARK_VM_LOOP:
     	
DUP_PTR: 
 VM_FETCH:			DUP_CHAR: 
 JZ_VM_DONE:
	   	 
IO_OUT:	
VM_EMIT:  STEP_1:   	
INC_PTR:	   JMP_VM_LOOP:
 
   	
MARK_VM_DONE:
    	 
DROP_NULL: 

DROP_PTR: 

FLOW:
EXIT:
HALT:
