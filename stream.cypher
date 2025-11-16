

MERGE (:Pessoa:User {cpf: "2001", nome: "Marcos Dias"});
MERGE (:Pessoa:User {cpf: "2002", nome: "Camila Rocha"});
MERGE (:Pessoa:User {cpf: "2003", nome: "Patrícia Gomes"});
MERGE (:Pessoa:User {cpf: "2004", nome: "Ricardo Salomão"});
MERGE (:Pessoa:User {cpf: "2005", nome: "Larissa Melo"});
MERGE (:Pessoa:User {cpf: "2006", nome: "Thiago Pinto"});
MERGE (:Pessoa:User {cpf: "2007", nome: "Roberta Guedes"});
MERGE (:Pessoa:User {cpf: "2008", nome: "William Sampaio"});
MERGE (:Pessoa:User {cpf: "2009", nome: "Sara Martins"});
MERGE (:Pessoa:User {cpf: "2010", nome: "Paulo Fernandes"});


MERGE (:Pessoa:Actor {cpf: "3001", nome: "João Andrade"});
MERGE (:Pessoa:Actor {cpf: "3002", nome: "Natália Esteves"});
MERGE (:Pessoa:Actor {cpf: "3003", nome: "Felipe Souza"});
MERGE (:Pessoa:Actor {cpf: "3004", nome: "Letícia Farias"});
MERGE (:Pessoa:Actor {cpf: "3005", nome: "Bruno Thomaz"});
MERGE (:Pessoa:Actor {cpf: "3006", nome: "Marina Couto"});
MERGE (:Pessoa:Actor {cpf: "3007", nome: "Renato Pires"});
MERGE (:Pessoa:Actor {cpf: "3008", nome: "Sabrina Castro"});
MERGE (:Pessoa:Actor {cpf: "3009", nome: "Daniel Rezende"});
MERGE (:Pessoa:Actor {cpf: "3010", nome: "Aline Monteiro"});

MERGE (:Pessoa:Director {cpf: "4001", nome: "Roberto Klein"});
MERGE (:Pessoa:Director {cpf: "4002", nome: "Tatiana Alves"});
MERGE (:Pessoa:Director {cpf: "4003", nome: "Hugo Brito"});
MERGE (:Pessoa:Director {cpf: "4004", nome: "Daniela Pires"});
MERGE (:Pessoa:Director {cpf: "4005", nome: "Sérgio Medeiros"});
MERGE (:Pessoa:Director {cpf: "4006", nome: "Viviane Duarte"});
MERGE (:Pessoa:Director {cpf: "4007", nome: "Marcelo Lima"});
MERGE (:Pessoa:Director {cpf: "4008", nome: "Renata Vasconcellos"});
MERGE (:Pessoa:Director {cpf: "4009", nome: "Diego Rangel"});
MERGE (:Pessoa:Director {cpf: "4010", nome: "Priscila Coelho"});


MERGE (:Stream:Movie {nome: "Inception", duracao: 148});
MERGE (:Stream:Movie {nome: "Interstellar", duracao: 169});
MERGE (:Stream:Movie {nome: "The Matrix", duracao: 136});
MERGE (:Stream:Movie {nome: "Gladiator", duracao: 155});
MERGE (:Stream:Movie {nome: "Avatar", duracao: 162});
MERGE (:Stream:Movie {nome: "Titanic", duracao: 195});
MERGE (:Stream:Movie {nome: "The Batman", duracao: 175});
MERGE (:Stream:Movie {nome: "Joker", duracao: 122});
MERGE (:Stream:Movie {nome: "Oppenheimer", duracao: 180});
MERGE (:Stream:Movie {nome: "Dune", duracao: 155});


MERGE (:Stream:Series {nome: "Breaking Bad", episodio: 1, temporada: 1});
MERGE (:Stream:Series {nome: "Dark", episodio: 1, temporada: 1});
MERGE (:Stream:Series {nome: "Stranger Things", episodio: 1, temporada: 1});
MERGE (:Stream:Series {nome: "The Witcher", episodio: 1, temporada: 1});
MERGE (:Stream:Series {nome: "The Boys", episodio: 1, temporada: 1});
MERGE (:Stream:Series {nome: "The Crown", episodio: 1, temporada: 1});
MERGE (:Stream:Series {nome: "Westworld", episodio: 1, temporada: 1});
MERGE (:Stream:Series {nome: "House of Cards", episodio: 1, temporada: 1});
MERGE (:Stream:Series {nome: "Loki", episodio: 1, temporada: 1});
MERGE (:Stream:Series {nome: "Sherlock", episodio: 1, temporada: 1});


MERGE (:Genre {tipo: "Ação"});
MERGE (:Genre {tipo: "Drama"});
MERGE (:Genre {tipo: "Comédia"});
MERGE (:Genre {tipo: "Ficção Científica"});
MERGE (:Genre {tipo: "Fantasia"});
MERGE (:Genre {tipo: "Terror"});
MERGE (:Genre {tipo: "Suspense"});
MERGE (:Genre {tipo: "Romance"});
MERGE (:Genre {tipo: "Animação"});
MERGE (:Genre {tipo: "Documentário"});



MATCH (u:User {cpf:"2001"}), (m:Movie {nome:"Inception"})
MERGE (u)-[:WATCHED {data: date("2024-01-10"), rating: 5}]->(m);

MATCH (u:User {cpf:"2002"}), (m:Movie {nome:"Interstellar"})
MERGE (u)-[:WATCHED {data: date("2024-02-14"), rating: 4}]->(m);

MATCH (u:User {cpf:"2003"}), (m:Movie {nome:"The Matrix"})
MERGE (u)-[:WATCHED {data: date("2024-03-02"), rating: 5}]->(m);

MATCH (u:User {cpf:"2004"}), (m:Movie {nome:"Gladiator"})
MERGE (u)-[:WATCHED {data: date("2024-04-18"), rating: 3}]->(m);

MATCH (u:User {cpf:"2005"}), (m:Movie {nome:"Avatar"})
MERGE (u)-[:WATCHED {data: date("2024-05-21"), rating: 4}]->(m);



MATCH (u:User {cpf:"2006"}), (s:Series {nome:"Breaking Bad"})
MERGE (u)-[:WATCHED {data: date("2024-06-01"), rating: 5}]->(s);

MATCH (u:User {cpf:"2007"}), (s:Series {nome:"Dark"})
MERGE (u)-[:WATCHED {data: date("2024-06-10"), rating: 5}]->(s);

MATCH (u:User {cpf:"2008"}), (s:Series {nome:"Stranger Things"})
MERGE (u)-[:WATCHED {data: date("2024-07-03"), rating: 4}]->(s);

MATCH (u:User {cpf:"2009"}), (s:Series {nome:"The Witcher"})
MERGE (u)-[:WATCHED {data: date("2024-07-18"), rating: 3}]->(s);

MATCH (u:User {cpf:"2010"}), (s:Series {nome:"The Boys"})
MERGE (u)-[:WATCHED {data: date("2024-08-05"), rating: 4}]->(s);


// --- ACTORS em FILMES ---
MATCH (a:Actor {cpf:"3001"}), (m:Movie {nome:"Inception"}) MERGE (a)-[:ACTED_IN]->(m);
MATCH (a:Actor {cpf:"3002"}), (m:Movie {nome:"Interstellar"}) MERGE (a)-[:ACTED_IN]->(m);
MATCH (a:Actor {cpf:"3003"}), (m:Movie {nome:"The Matrix"}) MERGE (a)-[:ACTED_IN]->(m);
MATCH (a:Actor {cpf:"3004"}), (m:Movie {nome:"Gladiator"}) MERGE (a)-[:ACTED_IN]->(m);
MATCH (a:Actor {cpf:"3005"}), (m:Movie {nome:"Avatar"}) MERGE (a)-[:ACTED_IN]->(m);

// --- ACTORS em SERIES ---
MATCH (a:Actor {cpf:"3006"}), (s:Series {nome:"Breaking Bad"}) MERGE (a)-[:ACTED_IN]->(s);
MATCH (a:Actor {cpf:"3007"}), (s:Series {nome:"Dark"}) MERGE (a)-[:ACTED_IN]->(s);
MATCH (a:Actor {cpf:"3008"}), (s:Series {nome:"Stranger Things"}) MERGE (a)-[:ACTED_IN]->(s);
MATCH (a:Actor {cpf:"3009"}), (s:Series {nome:"The Witcher"}) MERGE (a)-[:ACTED_IN]->(s);
MATCH (a:Actor {cpf:"3010"}), (s:Series {nome:"The Boys"}) MERGE (a)-[:ACTED_IN]->(s);
 
 // --- DIRECTORS em FILMES ---
MATCH (d:Director {cpf:"4001"}), (m:Movie {nome:"Inception"}) MERGE (d)-[:DIRECTED]->(m);
MATCH (d:Director {cpf:"4002"}), (m:Movie {nome:"Interstellar"}) MERGE (d)-[:DIRECTED]->(m);
MATCH (d:Director {cpf:"4003"}), (m:Movie {nome:"The Matrix"}) MERGE (d)-[:DIRECTED]->(m);
MATCH (d:Director {cpf:"4004"}), (m:Movie {nome:"Gladiator"}) MERGE (d)-[:DIRECTED]->(m);
MATCH (d:Director {cpf:"4005"}), (m:Movie {nome:"Avatar"}) MERGE (d)-[:DIRECTED]->(m);

// --- DIRECTORS em SERIES ---
MATCH (d:Director {cpf:"4006"}), (s:Series {nome:"Breaking Bad"}) MERGE (d)-[:DIRECTED]->(s);
MATCH (d:Director {cpf:"4007"}), (s:Series {nome:"Dark"}) MERGE (d)-[:DIRECTED]->(s);
MATCH (d:Director {cpf:"4008"}), (s:Series {nome:"Stranger Things"}) MERGE (d)-[:DIRECTED]->(s);
MATCH (d:Director {cpf:"4009"}), (s:Series {nome:"The Witcher"}) MERGE (d)-[:DIRECTED]->(s);
MATCH (d:Director {cpf:"4010"}), (s:Series {nome:"The Boys"}) MERGE (d)-[:DIRECTED]->(s);


MATCH (f:Movie {nome: "Inception"})
MATCH (g:Genre {tipo: "Ficção Científica"})
MERGE (f)-[:IN_GENRE]->(g);

MATCH (f:Movie {nome: "Interstellar"})
MATCH (g:Genre {tipo: "Ficção Científica"})
MERGE (f)-[:IN_GENRE]->(g);

MATCH (f:Movie {nome: "The Matrix"})
MATCH (g:Genre {tipo: "Ficção Científica"})
MERGE (f)-[:IN_GENRE]->(g);

MATCH (f:Movie {nome: "Gladiator"})
MATCH (g:Genre {tipo: "Ação"})
MERGE (f)-[:IN_GENRE]->(g);

MATCH (f:Movie {nome: "Avatar"})
MATCH (g:Genre {tipo: "Ficção Científica"})
MERGE (f)-[:IN_GENRE]->(g);

MATCH (f:Movie {nome: "Titanic"})
MATCH (g:Genre {tipo: "Romance"})
MERGE (f)-[:IN_GENRE]->(g);

MATCH (f:Movie {nome: "The Batman"})
MATCH (g:Genre {tipo: "Ação"})
MERGE (f)-[:IN_GENRE]->(g);

MATCH (f:Movie {nome: "Joker"})
MATCH (g:Genre {tipo: "Drama"})
MERGE (f)-[:IN_GENRE]->(g);

MATCH (f:Movie {nome: "Oppenheimer"})
MATCH (g:Genre {tipo: "Drama"})
MERGE (f)-[:IN_GENRE]->(g);

MATCH (f:Movie {nome: "Dune"})
MATCH (g:Genre {tipo: "Ficção Científica"})
MERGE (f)-[:IN_GENRE]->(g);
