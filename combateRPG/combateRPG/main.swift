import Foundation

var nomePlayer = readLine() ?? ""
var vidaPlayer = 200
var vidaMaximaPlayer = 200
var danoBasePlayer = 3
print("Escolha sua arma entre Espada, Lanca e Soco")
var armaPlayer = readLine() ?? ""
var playerLevel = 1
var playerXP = 0
let xpParaProximoNivel = 50



//topico 2 - variaveis do inimigo

let nomesInimigos = ["Goblin", "Orc", "Dragão filhote", "Dragão Ancião"]
let vidasInimigos = [20, 50, 120, 500]
let danosInimigos = [1, 5, 10, 25]
let xpPorInimigo = [10, 50, 200, 500]

//variaveis para a batalha atual

var nomeEnemyAtual = nomesInimigos[0]
var vidaEnemyAtual = vidasInimigos[0]
var danoEnemyAtual = danosInimigos[0]
var xpEnemyAtual = xpPorInimigo[0]

//Log de batalha
var logBatalha: [String] = []

//topico 3 - funcões
func mostrarStatus() {
    print("-------------------------------------------------")
    print("Nome: \(nomePlayer) | vida: \(vidaPlayer) | dano: \(danoBasePlayer)")
    print("-------------------------------------------------")
    print("Inimigo: \(nomeEnemyAtual) | vida: \(vidaEnemyAtual)")
}

func ganharXP(quantidade : Int){
    playerXP = quantidade
    if quantidade >= xpParaProximoNivel{
        playerLevel += 1
        print("Parabens você subiu para o nivel: \(playerLevel)")
        playerXP = 0
        danoBasePlayer += 5
        vidaMaximaPlayer += 50
        vidaPlayer = vidaMaximaPlayer
        print("Seu dano base aumentou para: \(danoBasePlayer)")
        print("Você se curou e sua vida aumentou para: \(vidaMaximaPlayer) ")
    }else{
        print("XP: \(playerXP)/\(xpParaProximoNivel)")
    }
    
}

func calcularDanoPlayer() -> Int {
    var danoArma : Int = 0
    var totalDano = danoArma
    switch armaPlayer {
    case "Espada":
        danoArma = 5
         totalDano = danoArma
        if vidaPlayer <= (vidaMaximaPlayer/2){
            totalDano += (danoArma * 2) + danoBasePlayer
        }
        case "Lanca":
        danoArma = 8
        totalDano = danoArma
        if playerLevel >= 3{
            totalDano += (danoArma * 3) + danoBasePlayer
        }
    default:
        totalDano += danoBasePlayer * 2
    }
    return totalDano
}
func turnoDoPlayer() {
    var danoCausado = 0
    danoCausado = calcularDanoPlayer()
    vidaEnemyAtual = vidaEnemyAtual - danoCausado

}
func turnoDoInimigo() {
    vidaPlayer = vidaPlayer - danoEnemyAtual
}
func escolha() {
    print("Qual sua proximo movimento")
    print("Curar ou Lutar")
    let escolhas = readLine()
    switch escolhas {
    case "Curar":
        cura()
    default:
        turnoDoPlayer()
    }
}
func cura(){
    let curar = 60
    vidaPlayer += curar
    if vidaPlayer > vidaMaximaPlayer {
        vidaPlayer = vidaMaximaPlayer
    }
}

for i in 0..<nomesInimigos.count {
    nomeEnemyAtual = nomesInimigos[i]
    vidaEnemyAtual = vidasInimigos[i]
    danoEnemyAtual = danosInimigos[i]
    xpEnemyAtual = xpPorInimigo[i]
    print("Você encontrou um terrivel \(nomeEnemyAtual)")
    while vidaPlayer > 0 && vidaEnemyAtual > 0{
        mostrarStatus()
        print("Precione enter ou return para continuar")
        _ = readLine()
        escolha()
        turnoDoInimigo()
        if vidaEnemyAtual <= 0 {
            ganharXP(quantidade: xpEnemyAtual)
        }
    }
    if vidaPlayer <= 0{
        print("Você foi derrotado por \(nomeEnemyAtual)")
    }
    }
if vidaPlayer > 0{
    print("Parabens \(nomePlayer) você venceu todos os inimigos pelo caminho")
}


