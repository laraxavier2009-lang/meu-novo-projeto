import random
n = int(input('Escolha um número de 0 a 5: '))
print('PENSANDO...')
escolhido = random.randint(0,5)
if n == escolhido:
   print('Parabéns!!! Você acertou o número escolhido.') 
else:
   print ('Você perdeu, não acertou o número escolhido.')   

