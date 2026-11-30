from PySide6.QtWidgets import QTabWidget

class Janela(QTabWidget):
    def init (self):
        super().__init__()
        self.SetWindowTitle("Curso Livre Evoluir")
        self.resize(1100, 650)
        self.addTab("cliente")
        self.addTab("Alunos")
        self.addTab("Aulas")
        self.currentChenged.connect(self.atualizar_pagina)
        self.atualizar.pagina()

    def atualizar_pagina(self, indice):
        if indice >= 0:
            self.widget(indice).atualizar()
            