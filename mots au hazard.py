import pandas as pd
import numpy as  np

mots = pd.read_csv("liste_francais.txt", header=None)

codes = [1175 , 55522 , 2225 , 44474 , 3375, 33374 , 44225 , 22224 , 557103 , 11122]
c0 = codes.copy()

# 1) 5  7  11
# 2) 2  2  555
# 3) 5  2  22
# 4) 4  7  444
# 5) 5  7  33
# 6) 4  7  333
# 7) 25  2  44
# 8) 4  2  222
# 9) Comme Bruno, j'ai un problème.
# Je trouve f''(sqrt(2)) /8 = 5 + 8sqrt(2)
# Sinon, challenge 2 : t = 7 et challenge 3 : 55.
# 10) 2  2  111
 
mts = ["toujours" , "les" , "vaillants" , "élèves" , "de" , "Wallon" , "seront" , "victorieux" , "des" , "concours"]
        
for i in range(20):
    codes.append(np.random.randint(1_000_00))
    mts.append(mots.loc[np.random.randint(len(mots))][0])
np.random.seed(2) 
assert len(codes) == len (set(codes))
assert len(mts) == len (set(mts))   
paires = list(zip(codes,mts))    
paires.sort()

for i in range(6):
    print("\\hline")
    prs = paires[5*i:5*i+5]
    chaine=''
    for j in range(5) :
        chaine=chaine+str(prs[j][0])+" & "
    print(chaine[:-2]+'\\\\')    
    print("\\hline")
    chaine=''
    for j in range(5) :
        chaine=chaine+(prs[j][1])+" & "
    print(chaine[:-2]+'\\\\')   
    print("\\hline")

print({i+1:(x,97-x%97) for (i,x) in enumerate(c0)})
