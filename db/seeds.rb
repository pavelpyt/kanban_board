# Only for dev purposes so we do not create duplicities
Card.destroy_all
Column.destroy_all
Board.destroy_all


board = Board.create(name: "Sprint planning")

[ "To Do", "In Progress", "Review", "Done" ].each do |column_name|
  board.columns.create(name: column_name)
end
cards_data = [
  { column: "To Do", title: "Vytvořit wireframy", task: "Navrhnout drátěné modely hlavních obrazovek pro schválení klientem.", start_date: "2026-05-20", end_date: "2026-05-22", category: "frontend" },
  { column: "To Do", title: "Nastavit CI/CD", task: "Zprovoznit automatické testování a nasazení při každém pushi do main větve.", start_date: "2026-05-25", end_date: "2026-05-27", category: "devops" },
  { column: "In Progress", title: "Implementace API", task: "Vytvořit REST endpointy pro správu ticketů a jejich stavů.", start_date: "2026-05-15", end_date: "2026-05-30", category: "backend" },
  { column: "Review", title: "Vytvořit dokumentaci", task: "Sepsat uživatelskou příručku k novému modulu reportů.", start_date: "2026-05-20", end_date: "2026-05-22", category: "frontend" },
  { column: "Review", title: "Upravit source kód", task: "Refaktorovat validace v modelu Card podle připomínek z code review.", start_date: "2026-05-25", end_date: "2026-05-27", category: "devops" },
  { column: "Done", title: "Komunikace se zákazníka", task: "Sjednat rozsah a termíny další fáze projektu na callu s klientem.", start_date: "2026-05-15", end_date: "2026-05-30", category: "backend" },
  { column: "To Do", title: "Business analýza", task: "Zmapovat požadavky obchodního oddělení na nový reportovací modul.", start_date: "2026-05-20", end_date: "2026-05-22", category: "frontend" },
  { column: "Review", title: "Databázový model", task: "Zkontrolovat normalizaci tabulek a navrhnout chybějící indexy.", start_date: "2026-05-25", end_date: "2026-05-27", category: "devops" },
  { column: "In Progress", title: "Compliance check", task: "Ověřit soulad zpracování dat s interní bezpečnostní politikou.", start_date: "2026-05-15", end_date: "2026-05-30", category: "backend" },
  { column: "Done", title: "Testování výkonu", task: "Zátěžové testy API endpointů při simulaci 100 souběžných uživatelů.", start_date: "2026-05-10", end_date: "2026-05-14", category: "devops" },
  { column: "To Do", title: "Návrh datového exportu", task: "Navrhnout formát CSV exportu pro měsíční reporty vedení.", start_date: "2026-05-28", end_date: "2026-06-01", category: "backend" },
  { column: "In Progress", title: "Oprava responzivity", task: "Doladit zobrazení kanban boardu na mobilních zařízeních.", start_date: "2026-05-18", end_date: "2026-05-24", category: "frontend" }
]

cards_data.each do |card_data|
  column = Column.find_by(name: card_data[:column])
  column.cards.create(
    title: card_data[:title],
    task: card_data[:task],
    start_date: card_data[:start_date],
    end_date: card_data[:end_date],
    category: card_data[:category]
  )
end
