[![build](https://github.com/matmirr/TheStarters/actions/workflows/ci.yml/badge.svg)](https://github.com/matmirr/TheStarters/actions/workflows/ci.yml)

# Parcial Objetos — The Starters

## Tema 1

Todo entrenador recuerda su primera elección en el laboratorio del Profesor Oak: Bulbasaur, Charmander o Squirtle. (Y algunos, que se quedaron dormidos, salieron con un Pikachu.) Nos pidieron modelar el mundo Pokémon utilizando los conceptos del paradigma de objetos.

*Aclaración: no hace falta escribir getters, setters ni tests. Alcanza con declarar los atributos e indicar cuáles tienen accessors.*

### Punto 1: ¡Está evolucionando! (3 puntos)

De cada pokémon conocemos su apodo y su nivel (de 1 a 100). Hay pokémon de distintas especies: en la región de Kanto se conocen 151, pero en este parcial vamos a trabajar solo con las de la tabla.

| Especie | Evoluciona a | Nivel de evolución |
| --- | --- | --- |
| Bulbasaur | Ivysaur | 16 |
| Ivysaur | Venusaur | 32 |
| Venusaur | — | — |
| Charmander | Charmeleon | 16 |
| Charmeleon | Charizard | 36 |
| Charizard | — | — |
| Squirtle | Wartortle | 16 |
| Wartortle | Blastoise | 36 |
| Blastoise | — | — |

Cuando un pokémon sube de nivel y alcanza el nivel de evolución de su especie, evoluciona. Las especies sin evolución simplemente suben de nivel. Al evolucionar, el pokémon **sigue siendo el mismo**: conserva su apodo y su nivel, pero pasa a ser de la nueva especie.

**¡Elegí tu starter!** De la tabla, elegí una sola familia (por ejemplo: Charmander, Charmeleon y Charizard) y modelá solamente esas tres especies. Después creá a tu pokémon inicial, de nivel 5, con el apodo que quieras: te va a acompañar en el resto del parcial.

Se pide:

- Modelar las especies de la familia elegida y crear tu starter con su apodo.
- Que un pokémon pueda **subir de nivel**, teniendo en cuenta las reglas del negocio. En caso de no cumplir alguna, defina de qué manera debe responder.

### Punto 2: ¡Pokébola, ve! (2 puntos)

Los entrenadores salen a capturar pokémon salvajes, es decir, los que no tienen entrenador. Cada entrenador lleva una mochila con pokébolas y tiene un equipo de hasta 6 pokémon. Vos también sos entrenador: tu equipo empieza con tu starter y tu mochila, con algunas pokébolas.

Toda pokébola captura a un pokémon si es salvaje, y además:

- **Pokéball:** cada una tiene su propia potencia, y el nivel del pokémon no puede superarla.
- **Superball:** también tiene su propia potencia, pero el nivel del pokémon puede llegar hasta el doble.
- **Ultraball:** todavía puede evolucionar.
- **Masterball:** no pide nada más.

Se pide:

- Saber si una pokébola **captura** a un pokémon.
- Que un entrenador pueda **lanzar una pokébola de su mochila a un pokémon**. La pokébola se pierde, capture o no al pokémon; si lo captura, el pokémon pasa al equipo del entrenador. No se puede lanzar una pokébola que no está en la mochila, ni hacerlo con el equipo completo. En caso de no cumplir alguna regla, defina de qué manera debe responder.

### Punto 3: ¡Te reto! (3 puntos)

Un entrenador puede desafiar a otro a un combate: cada uno pone a su pokémon de mayor nivel y gana el de mayor nivel (si empatan, gana el de quien desafió). El pokémon ganador sube de nivel (salvo que ya esté en el nivel máximo), y queda registrado que su entrenador venció al otro. Para combatir, los dos entrenadores tienen que tener al menos un pokémon: hay que validarlo antes de empezar el combate.

En su viaje, un entrenador quiere superar distintos **desafíos**:

- **Entrenadores del camino:** se superan venciéndolos en un combate.
- **Gimnasios:** adentro hay desafíos de cualquier tipo: entrenadores e incluso otros gimnasios. Un gimnasio se supera superando todos sus desafíos.

Se pide:

- Que un entrenador pueda **desafiar a otro**.
- Saber si un entrenador **superó un desafío**.
- Mostrar por consola cómo **entrenarías a tu starter para superar el gimnasio de Ciudad Plateada**: adentro hay un campista con un Geodude de nivel 10 y el líder Brock con un Onix de nivel 14 (para este parcial, ninguno de los dos evoluciona). Mostrá también cómo se consulta si superaste ese gimnasio.
- Modelar **el Gimnasio de la Meseta Añil**, donde hay que superar el gimnasio de Ciudad Plateada y al entrenador de élite **Ash**, cuyo equipo es un Charizard de nivel 40 (si no es de tu familia, alcanza con modelarlo como una especie sin evolución).

### Punto 4: ¿Sos un Maestro Pokémon? (2 puntos)

Cada entrenador tiene su propio criterio para considerarse un Maestro Pokémon, y puede cambiarlo a lo largo de su viaje:

- **Campeón:** superó el Gimnasio de la Meseta Añil.
- **Criador:** ningún pokémon de su equipo puede seguir evolucionando.
- **Callejero:** venció a más de 10 entrenadores distintos.

Se pide saber si un entrenador **es un Maestro Pokémon**, y mostrar cómo tu entrenador **cambia de criterio**.

### Punto Bonus: ¡Pika pika! (1 punto extra)

Agregar a **Pikachu**, que evoluciona a **Raichu** (sin evolución). Pikachu no evoluciona por nivel: lo hace solamente si se le da una Piedra Trueno.

Se pide que un pokémon pueda **recibir una Piedra Trueno**. Si el pokémon no evoluciona con la piedra, la operación debe fallar: no puede terminar como si nada hubiera pasado.

**Nota:** la nota es la suma de los puntos obtenidos, con un máximo de 10. Se aprueba con 6. Los puntos 1 a 4 suman 10; el bonus es opcional y suma 1 punto extra.

---



## Tema 2

Todo entrenador recuerda su primera elección en el laboratorio del Profesor Oak: Bulbasaur, Charmander o Squirtle. (Y algunos, que se quedaron dormidos, salieron con un Pikachu.) Nos pidieron modelar el mundo Pokémon utilizando los conceptos del paradigma de objetos.

*Aclaración: no hace falta escribir getters, setters ni tests. Alcanza con declarar los atributos e indicar cuáles tienen accessors.*

### Punto 1: ¡Está evolucionando! (3 puntos)

De cada pokémon conocemos su apodo y su nivel (de 1 a 50). Hay pokémon de distintas especies: en la región de Kanto se conocen 151, pero en este parcial vamos a trabajar solo con las de la tabla.

| Especie | Evoluciona a | Nivel de evolución |
| --- | --- | --- |
| Bulbasaur | Ivysaur | 16 |
| Ivysaur | Venusaur | 32 |
| Venusaur | — | — |
| Charmander | Charmeleon | 16 |
| Charmeleon | Charizard | 36 |
| Charizard | — | — |
| Squirtle | Wartortle | 16 |
| Wartortle | Blastoise | 36 |
| Blastoise | — | — |

Cuando un pokémon sube de nivel y alcanza el nivel de evolución de su especie, evoluciona. Las especies sin evolución simplemente suben de nivel. Al evolucionar, el pokémon **sigue siendo el mismo**: conserva su apodo y su nivel, pero pasa a ser de la nueva especie.

**¡Elegí tu starter!** De la tabla, elegí una sola familia (por ejemplo: Charmander, Charmeleon y Charizard) y modelá solamente esas tres especies. Después creá a tu pokémon inicial, de nivel 5, con el apodo que quieras: te va a acompañar en el resto del parcial.

Se pide:

- Modelar las especies de la familia elegida y crear tu starter con su apodo.
- Que un pokémon pueda **subir de nivel**, teniendo en cuenta las reglas del negocio. En caso de no cumplir alguna, defina de qué manera debe responder.

### Punto 2: ¡Pokébola, ve! (2 puntos)

Los entrenadores salen a capturar pokémon salvajes, es decir, los que no tienen entrenador. Cada entrenador lleva una mochila con pokébolas y tiene un equipo de hasta 6 pokémon. Vos también sos entrenador: tu equipo empieza con tu starter y tu mochila, con algunas pokébolas.

Toda pokébola captura a un pokémon si es salvaje, y además:

- **Pokéball:** cada una tiene su propia potencia, y el nivel del pokémon no puede superarla.
- **Superball:** también tiene su propia potencia, pero el nivel del pokémon puede llegar hasta su potencia más 10.
- **Ultraball:** ya no puede evolucionar más.
- **Masterball:** no pide nada más.

Se pide:

- Saber si una pokébola **captura** a un pokémon.
- Que un entrenador pueda **lanzar una pokébola de su mochila a un pokémon**. La pokébola se pierde, capture o no al pokémon; si lo captura, el pokémon pasa al equipo del entrenador. No se puede lanzar una pokébola que no está en la mochila, ni hacerlo con el equipo completo. En caso de no cumplir alguna regla, defina de qué manera debe responder.

### Punto 3: ¡Te reto! (3 puntos)

Un entrenador puede desafiar a otro a un combate: cada uno pone a su pokémon de mayor nivel y gana el de mayor nivel (si empatan, gana el de quien fue desafiado). El pokémon ganador sube de nivel (salvo que ya esté en el nivel máximo), y queda registrado que su entrenador venció al otro. Para combatir, los dos entrenadores tienen que tener al menos un pokémon: hay que validarlo antes de empezar el combate.

En su viaje, un entrenador quiere superar distintos **desafíos**:

- **Entrenadores del camino:** se superan venciéndolos en un combate.
- **Gimnasios:** adentro hay desafíos de cualquier tipo: entrenadores e incluso otros gimnasios. Un gimnasio se supera superando todos sus desafíos.

Se pide:

- Que un entrenador pueda **desafiar a otro**.
- Saber si un entrenador **superó un desafío**.
- Mostrar por consola cómo **entrenarías a tu starter para superar el gimnasio de Ciudad Celeste**: adentro hay una nadadora con un Goldeen de nivel 15 y la líder Misty con un Starmie de nivel 18 (para este parcial, ninguno de los dos evoluciona). Mostrá también cómo se consulta si superaste ese gimnasio.
- Modelar **el Gimnasio de la Meseta Añil**, donde hay que superar el gimnasio de Ciudad Celeste y al entrenador de élite **Gary**, cuyo equipo es un Blastoise de nivel 40 (si no es de tu familia, alcanza con modelarlo como una especie sin evolución).

### Punto 4: ¿Sos un Maestro Pokémon? (2 puntos)

Cada entrenador tiene su propio criterio para considerarse un Maestro Pokémon, y puede cambiarlo a lo largo de su viaje:

- **Campeón:** superó el Gimnasio de la Meseta Añil.
- **Veterano:** su pokémon de mayor nivel es de nivel 40 o más.
- **Completo:** tiene el equipo completo.

Se pide saber si un entrenador **es un Maestro Pokémon**, y mostrar cómo tu entrenador **cambia de criterio**.

### Punto Bonus: ¡Pika pika! (1 punto extra)

Agregar a **Pikachu**, que evoluciona a **Raichu** (sin evolución). Pikachu no evoluciona por nivel: lo hace solamente si se le da una Piedra Trueno y ya tiene nivel 20 o más.

Se pide que un pokémon pueda **recibir una Piedra Trueno**. Si el pokémon no evoluciona con la piedra, o todavía no tiene el nivel necesario, la operación debe fallar: no puede terminar como si nada hubiera pasado.

**Nota:** la nota es la suma de los puntos obtenidos, con un máximo de 10. Se aprueba con 6. Los puntos 1 a 4 suman 10; el bonus es opcional y suma 1 punto extra.