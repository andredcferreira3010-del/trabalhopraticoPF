<<<<<<< HEAD
treinadores :: [Treinador]
treinadores = [treinador1, treinador2]

aulas :: [Aula]
aulas = [aula1, aula2]

inscricoesCheias :: [Inscricao]
inscricoesCheias =
    [ Inscricao 1 1
    , Inscricao 2 1
    , Inscricao 3 1
    , Inscricao 4 1
    , Inscricao 5 1
    , Inscricao 6 1
    , Inscricao 7 1
    , Inscricao 8 1
    , Inscricao 9 1
    , Inscricao 10 1
=======
module TestData where

import Model

socio1 :: Socio
socio1 = Socio 1 "Andre" 20 True

socio2 :: Socio
socio2 = Socio 2 "Maria" 22 True

socio3 :: Socio
socio3 = Socio 3 "Joao" 25 False

socios :: [Socio]
socios = [socio1, socio2, socio3]

treinador1 :: Treinador
treinador1 = Treinador 1 "Pedro" "Musculacao"

treinador2 :: Treinador
treinador2 = Treinador 2 "Ana" "Crossfit"

aula1 :: Aula
aula1 = Aula 1 "Crossfit" 10 2

aula2 :: Aula
aula2 = Aula 2 "Musculacao" 15 1

inscricoes :: [Inscricao]
inscricoes =
    [ Inscricao 1 1
    , Inscricao 2 1
>>>>>>> 5058ba08c55e35c638797391926477aa4c0d7913
    ]