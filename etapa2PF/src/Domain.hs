<<<<<<< HEAD
module Domain where

import Model

-- RECURSAO

contarSocios :: [Socio] -> Int
contarSocios [] = 0
contarSocios (_:xs) = 1 + contarSocios xs

procurarSocio :: IdSocio -> [Socio] -> Maybe Socio
procurarSocio _ [] = Nothing
procurarSocio idS (x:xs)
    | socioId x == idS = Just x
    | otherwise = procurarSocio idS xs

contarInscritos :: IdAula -> [Inscricao] -> Int
contarInscritos _ [] = 0
contarInscritos idA (x:xs)
    | aulaInscrita x == idA =
        1 + contarInscritos idA xs
    | otherwise =
        contarInscritos idA xs

temVagas :: Aula -> [Inscricao] -> Bool
temVagas aula lista =
    contarInscritos (aulaId aula) lista <
    capacidadeMaxima aula

-- MAP

listarNomesSocios :: [Socio] -> [String]
listarNomesSocios =
    map nomeSocio

-- FILTER

sociosAtivos :: [Socio] -> [Socio]
sociosAtivos =
    filter ativo

sociosInativos :: [Socio] -> [Socio]
sociosInativos =
    filter (not . ativo)

sociosMaiores21 :: [Socio] -> [Socio]
sociosMaiores21 =
    filter (\s -> idadeSocio s > 21)

-- FOLD

numeroInscricoes :: [Inscricao] -> Int
numeroInscricoes =
    foldr (\_ acc -> acc + 1) 0

idadeTotalSocios :: [Socio] -> Int
idadeTotalSocios =
    foldr (\s acc -> idadeSocio s + acc) 0

idadeMediaSocios :: [Socio] -> Double
idadeMediaSocios socios =
    fromIntegral (idadeTotalSocios socios)
        / fromIntegral (length socios)

-- MAYBE

procurarAula :: IdAula -> [Aula] -> Maybe Aula
procurarAula _ [] = Nothing
procurarAula idA (x:xs)
    | aulaId x == idA = Just x
    | otherwise = procurarAula idA xs

procurarTreinador :: IdTreinador -> [Treinador] -> Maybe Treinador
procurarTreinador _ [] = Nothing
procurarTreinador idT (x:xs)
    | treinadorId x == idT = Just x
    | otherwise = procurarTreinador idT xs

-- EITHER

inscreverSocio ::
    IdSocio ->
    IdAula ->
    Aula ->
    [Inscricao] ->
    Either String [Inscricao]

inscreverSocio idS idA aula lista
    | not (temVagas aula lista) =
        Left "Aula cheia"

    | otherwise =
        Right (Inscricao idS idA : lista)

cancelarInscricao ::
    IdSocio ->
    IdAula ->
    [Inscricao] ->
    [Inscricao]

cancelarInscricao idS idA =
    filter (\i ->
        socioInscrito i /= idS ||
        aulaInscrita i /= idA)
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
    ]
>>>>>>> 5058ba08c55e35c638797391926477aa4c0d7913
