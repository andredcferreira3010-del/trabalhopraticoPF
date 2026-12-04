module Main where

import Model
import Domain
import TestData

main :: IO ()
main = do
<<<<<<< HEAD

    putStrLn "===== GINASIO ====="
=======
    putStrLn "==== Plataforma de Gestao de Ginasio ===="
>>>>>>> 5058ba08c55e35c638797391926477aa4c0d7913

    putStrLn "\nNumero de socios:"
    print (contarSocios socios)

<<<<<<< HEAD
    putStrLn "\nNomes dos socios:"
    print (listarNomesSocios socios)

    putStrLn "\nSocios ativos:"
    print (sociosAtivos socios)

    putStrLn "\nSocios inativos:"
    print (sociosInativos socios)

    putStrLn "\nSocios maiores de 21:"
    print (sociosMaiores21 socios)

    putStrLn "\nNumero de inscricoes:"
    print (numeroInscricoes inscricoes)

    putStrLn "\nMedia de idades:"
    print (idadeMediaSocios socios)

    putStrLn "\nProcurar socio:"
    print (procurarSocio 2 socios)

    putStrLn "\nProcurar aula:"
    print (procurarAula 1 aulas)

    putStrLn "\nProcurar treinador:"
    print (procurarTreinador 1 treinadores)

    putStrLn "\nVerificar vagas:"
    print (temVagas aula1 inscricoes)

    putStrLn "\nInscrever socio:"
    print (inscreverSocio 3 1 aula1 inscricoes)

    putStrLn "\nCancelar inscricao:"
    print (cancelarInscricao 1 1 inscricoes)
=======
    putStrLn "\nProcurar socio com ID 2:"
    print (procurarSocio 2 socios)

    putStrLn "\nAula Crossfit tem vagas?"
    print (temVagas aula1 inscricoes)
>>>>>>> 5058ba08c55e35c638797391926477aa4c0d7913
