# ============================================
# INTRODUÇÃO AO RUBY - Projeto Básico
# Ruby é uma linguagem elegante e divertida!
# ============================================

# --------------------------------------------
# 1. HELLO WORLD - O clássico!
# --------------------------------------------
puts "☕ Olá, mundo Ruby!"
puts "=" * 40

# --------------------------------------------
# 2. VARIÁVEIS - Tipagem dinâmica
# --------------------------------------------
nome = "Maria"           # String
idade = 25               # Integer
altura = 1.65            # Float
programadora = true      # Boolean

puts "\n👤 VARIÁVEIS:"
puts "Nome: #{nome}"
puts "Idade: #{idade} anos"
puts "Altura: #{altura}m"
puts "É programadora? #{programadora}"

# --------------------------------------------
# 3. STRINGS - Métodos úteis
# --------------------------------------------
puts "\n📝 STRINGS:"
frase = "ruby é incrível"
puts "Original: #{frase}"
puts "Maiúscula: #{frase.upcase}"
puts "Capitalizada: #{frase.capitalize}"
puts "Tamanho: #{frase.length} caracteres"
puts "Invertida: #{frase.reverse}"

# --------------------------------------------
# 4. ARRAYS - Listas ordenadas
# --------------------------------------------
puts "\n📋 ARRAYS:"
frutas = ["maçã", "banana", "laranja", "uva"]
puts "Frutas: #{frutas}"
puts "Primeira: #{frutas.first}"
puts "Última: #{frutas.last}"
puts "Total: #{frutas.count} frutas"

# Adicionando elementos
frutas << "morango"
puts "Após adicionar morango: #{frutas}"

# --------------------------------------------
# 5. HASHES - Dicionários (chave => valor)
# --------------------------------------------
puts "\n📖 HASHES:"
pessoa = {
  nome: "João",
  idade: 30,
  cidade: "São Paulo",
  profissao: "Desenvolvedor"
}

puts "Pessoa: #{pessoa}"
puts "Nome: #{pessoa[:nome]}"
puts "Cidade: #{pessoa[:cidade]}"

# --------------------------------------------
# 6. CONDICIONAIS - if/elsif/else
# --------------------------------------------
puts "\n🔀 CONDICIONAIS:"
nota = 85

if nota >= 90
  puts "Nota #{nota}: Excelente! 🌟"
elsif nota >= 70
  puts "Nota #{nota}: Bom trabalho! 👍"
elsif nota >= 50
  puts "Nota #{nota}: Precisa melhorar 📚"
else
  puts "Nota #{nota}: Reprovado 😢"
end

# Forma compacta (ternário)
status = idade >= 18 ? "Maior de idade" : "Menor de idade"
puts "Status: #{status}"

# --------------------------------------------
# 7. LOOPS - Repetições
# --------------------------------------------
puts "\n🔄 LOOPS:"

# Each - o mais usado em Ruby
puts "Contando de 1 a 5:"
(1..5).each do |numero|
  puts "  Número: #{numero}"
end

# Times
puts "\nRepetindo 3 vezes:"
3.times do |i|
  puts "  Repetição #{i + 1}"
end

# Each com array
puts "\nIterando frutas:"
frutas.each { |fruta| puts "  🍎 #{fruta}" }

# --------------------------------------------
# 8. MÉTODOS (Funções)
# --------------------------------------------
puts "\n⚙️ MÉTODOS:"

def saudacao(nome)
  "Olá, #{nome}! Bem-vindo ao Ruby!"
end

def soma(a, b)
  a + b  # Ruby retorna a última expressão automaticamente
end

def calcular_area(largura, altura = 10)  # Valor padrão
  largura * altura
end

puts saudacao("Carlos")
puts "5 + 3 = #{soma(5, 3)}"
puts "Área (5x10): #{calcular_area(5)}"
puts "Área (5x8): #{calcular_area(5, 8)}"

# --------------------------------------------
# 9. CLASSES - Programação Orientada a Objetos
# --------------------------------------------
puts "\n🏗️ CLASSES:"

class Cachorro
  # Atributos acessíveis
  attr_accessor :nome, :raca
  attr_reader :idade  # Somente leitura
  
  # Construtor
  def initialize(nome, raca, idade)
    @nome = nome
    @raca = raca
    @idade = idade
  end
  
  # Método de instância
  def latir
    "#{@nome} diz: Au au! 🐕"
  end
  
  # Método com lógica
  def idade_humana
    @idade * 7
  end
  
  # Representação em string
  def to_s
    "#{@nome} (#{@raca}, #{@idade} anos)"
  end
end

# Criando objetos
rex = Cachorro.new("Rex", "Pastor Alemão", 3)
puts "Cachorro: #{rex}"
puts rex.latir
puts "Idade humana: #{rex.idade_humana} anos"

# --------------------------------------------
# 10. HERANÇA
# --------------------------------------------
puts "\n👨‍👩‍👧 HERANÇA:"

class Animal
  attr_accessor :nome
  
  def initialize(nome)
    @nome = nome
  end
  
  def respirar
    "#{@nome} está respirando..."
  end
end

class Gato < Animal  # Herda de Animal
  def miar
    "#{@nome} diz: Miau! 🐱"
  end
end

mimi = Gato.new("Mimi")
puts mimi.respirar  # Método herdado
puts mimi.miar      # Método próprio

# --------------------------------------------
# 11. BLOCKS, PROCS E LAMBDAS
# --------------------------------------------
puts "\n🧱 BLOCKS E LAMBDAS:"

# Block com map
numeros = [1, 2, 3, 4, 5]
dobrados = numeros.map { |n| n * 2 }
puts "Originais: #{numeros}"
puts "Dobrados: #{dobrados}"

# Select (filtrar)
pares = numeros.select { |n| n.even? }
puts "Pares: #{pares}"

# Lambda
multiplicar = ->(x, y) { x * y }
puts "Lambda 4 * 5 = #{multiplicar.call(4, 5)}"

# --------------------------------------------
# 12. SÍMBOLOS vs STRINGS
# --------------------------------------------
puts "\n💎 SÍMBOLOS:"
puts ":ruby é um símbolo (imutável e único)"
puts "Usado como chaves em hashes, mais eficiente"

# Símbolos são únicos na memória
puts ":teste.object_id == :teste.object_id? #{:teste.object_id == :teste.object_id}"
puts '"teste".object_id == "teste".object_id? #{"teste".object_id == "teste".object_id}'

# --------------------------------------------
# 13. TRATAMENTO DE ERROS
# --------------------------------------------
puts "\n⚠️ TRATAMENTO DE ERROS:"

begin
  resultado = 10 / 0
rescue ZeroDivisionError => e
  puts "Erro capturado: #{e.message}"
ensure
  puts "Este bloco sempre executa!"
end

# --------------------------------------------
# 14. EXEMPLO PRÁTICO - Mini Sistema
# --------------------------------------------
puts "\n" + "=" * 40
puts "☕ MINI SISTEMA DE CAFETERIA"
puts "=" * 40

class Produto
  attr_reader :nome, :preco
  
  def initialize(nome, preco)
    @nome = nome
    @preco = preco
  end
end

class Pedido
  def initialize
    @itens = []
  end
  
  def adicionar(produto, quantidade = 1)
    @itens << { produto: produto, quantidade: quantidade }
    puts "✓ Adicionado: #{quantidade}x #{produto.nome}"
  end
  
  def total
    @itens.sum { |item| item[:produto].preco * item[:quantidade] }
  end
  
  def exibir
    puts "\n📋 RESUMO DO PEDIDO:"
    puts "-" * 30
    @itens.each do |item|
      subtotal = item[:produto].preco * item[:quantidade]
      puts "#{item[:quantidade]}x #{item[:produto].nome} - R$ #{'%.2f' % subtotal}"
    end
    puts "-" * 30
    puts "TOTAL: R$ #{'%.2f' % total}"
  end
end

# Criando produtos
cafe = Produto.new("Café Expresso", 5.50)
cappuccino = Produto.new("Cappuccino", 8.00)
bolo = Produto.new("Fatia de Bolo", 12.00)

# Criando pedido
pedido = Pedido.new
pedido.adicionar(cafe, 2)
pedido.adicionar(cappuccino)
pedido.adicionar(bolo)
pedido.exibir

# --------------------------------------------
# FIM DO TUTORIAL
# --------------------------------------------
puts "\n" + "=" * 40
puts "🎉 Parabéns! Você viu o básico de Ruby!"
puts "=" * 40
puts "Para executar este arquivo:"
puts "  $ ruby hello_ruby.rb"
puts "\nDicas para continuar:"
puts "  • Ruby on Rails (framework web)"
puts "  • RSpec (testes)"
puts "  • Gems (bibliotecas)"
puts "=" * 40
