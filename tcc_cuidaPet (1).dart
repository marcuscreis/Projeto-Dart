
import 'dart:io';

abstract class Item {
  String nome;
  double preco;

  Item(this.nome, this.preco);

  void exibirDetalhes();
}

class Produto extends Item {
  Produto(super.nome, super.preco);

  @override
  void exibirDetalhes() {
    print("Produto: $nome - R\$ ${preco.toStringAsFixed(2)}");
  }
}

class Servico extends Item {
  Servico(super.nome, super.preco);

  @override
  void exibirDetalhes() {
    print("Serviço: $nome - R\$ ${preco.toStringAsFixed(2)}");
  }
}

class Cliente {
  String _nome = "";

  String get nome => _nome;

  set nome(String valor) {
    _nome = valor;
  }
}

abstract class Pagamento {
  double calcular(double valor);
}

class PagamentoDinheiro implements Pagamento {
  @override
  double calcular(double valor) => valor * 0.9;
}

class PagamentoCartao implements Pagamento {
  @override
  double calcular(double valor) => valor;
}

class Carrinho {
  final List<Item> _itens = [];

  List<Item> get itens => _itens;

  void adicionar(Item item) {
    if (_itens.length < 3) {
      _itens.add(item);
      print("${item.nome} adicionado.");
    } else {
      print("Carrinho cheio.");
    }
  }

  void listar() {
    if (_itens.isEmpty) {
      print("Carrinho vazio.");
      return;
    }

    for (var item in _itens) {
      item.exibirDetalhes();
    }
  }

  double total() {
    double soma = 0;
    for (var item in _itens) {
      soma += item.preco;
    }
    return soma;
  }

  void limpar() {
    _itens.clear();
  }
}

class SistemaCuidaPet {
  int totalVendas = 0;
  double valorTotalVendas = 0;

  final List<Produto> produtos = [
    Produto("Ração Royal Canin", 290),
    Produto("Ração Royal Canin Gatos", 492),
    Produto("Bifinho Keldog", 23.92),
    Produto("Fraldas Descartáveis", 38.61),
  ];

  final List<Servico> servicos = [
    Servico("Banho e Tosa", 55.99),
    Servico("Tosa Higiênica", 12.99),
    Servico("Hidratação dos Pelos", 20.99),
  ];

  void iniciar() {
    while (true) {
      Cliente cliente = Cliente();

      print("\nBem-vindo ao CuidaPet");
      print("Digite seu nome:");
      cliente.nome = stdin.readLineSync()!;

      if (cliente.nome == "cuidapetrestrito") {
        areaRestrita();
        continue;
      }

      Carrinho carrinho = Carrinho();

      bool atendendo = true;

      while (atendendo) {
        print("\n1 - Promoções");
        print("2 - Serviços");
        print("3 - Listar Carrinho");
        print("4 - Finalizar Compra");
        print("0 - Encerrar Sistema");

        int op = int.parse(stdin.readLineSync()!);

        switch (op) {
          case 1:
            menuProdutos(carrinho);
            break;

          case 2:
            menuServicos(carrinho);
            break;

          case 3:
            carrinho.listar();
            break;

          case 4:
            finalizarCompra(cliente, carrinho);
            atendendo = false;
            break;

          case 0:
            relatorio();
            return;
        }
      }
    }
  }

  void menuProdutos(Carrinho carrinho) {
    print("\n--- PRODUTOS ---");

    for (int i = 0; i < produtos.length; i++) {
      print("${i + 1} - ${produtos[i].nome}");
    }

    int escolha = int.parse(stdin.readLineSync()!);

    if (escolha >= 1 && escolha <= produtos.length) {
      carrinho.adicionar(produtos[escolha - 1]);
    }
  }

  void menuServicos(Carrinho carrinho) {
    print("\n--- SERVIÇOS ---");

    for (int i = 0; i < servicos.length; i++) {
      print("${i + 1} - ${servicos[i].nome}");
    }

    int escolha = int.parse(stdin.readLineSync()!);

    if (escolha >= 1 && escolha <= servicos.length) {
      carrinho.adicionar(servicos[escolha - 1]);
    }
  }

  void finalizarCompra(Cliente cliente, Carrinho carrinho) {
    double total = carrinho.total();

    print("Pagamento D ou C:");
    String forma = stdin.readLineSync()!;

    Pagamento pagamento;

    if (forma.toUpperCase() == "D") {
      pagamento = PagamentoDinheiro();
    } else {
      pagamento = PagamentoCartao();
    }

    double valorFinal = pagamento.calcular(total);

    totalVendas++;
    valorTotalVendas += valorFinal;

    print("\nCliente: ${cliente.nome}");
    print("Total: R\$ ${valorFinal.toStringAsFixed(2)}");

    carrinho.limpar();
  }

  void areaRestrita() {
    print("Nome do cliente:");
    String nome = stdin.readLineSync()!;

    print("Valor:");
    double valor = double.parse(stdin.readLineSync()!);

    print("Pagamento D ou C:");
    String forma = stdin.readLineSync()!;

    Pagamento pagamento =
        forma.toUpperCase() == "D"
            ? PagamentoDinheiro()
            : PagamentoCartao();

    double valorFinal = pagamento.calcular(valor);

    totalVendas++;
    valorTotalVendas += valorFinal;

    print("$nome pagará R\$ ${valorFinal.toStringAsFixed(2)}");
  }

  void relatorio() {
    print("\n--- RELATÓRIO FINAL ---");
    print("Vendas: $totalVendas");
    print("Faturamento: R\$ ${valorTotalVendas.toStringAsFixed(2)}");
  }
}

void main() {
  SistemaCuidaPet sistema = SistemaCuidaPet();
  sistema.iniciar();
}
