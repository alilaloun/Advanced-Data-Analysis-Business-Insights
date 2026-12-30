DROP SCHEMA IF EXISTS maven_advanced_sql;
CREATE SCHEMA maven_advanced_sql;
use maven_advanced_sql;

/* 1- 
 Assignment
"Bonjour". Nous avons appris qu'il y a une divergence entre les tableaux des commandes et des produits dans la base de données Candi.
Pourriez-vous utiliser vos connaissances en matière de jointure pour déterminer quels produits existent dans une table, mais pas dans l'autre ?
Merci et joyeux Halloween, 
Mandy.
*/
select	p.product_id,
		p.product_name,
		o.product_id as product_id_in_orders
from 	products p	left join orders o 
					on p.product_id=o.product_id
where o.product_id is null;

/* 2-
Bonjour, merci pour votre aide.
Notre équipe de marketing souhaite effectuer une analyse pour identifier les produits similaires en
termes de prix.
Pourriez-vous écrire une requête pour déterminer quels produits se situent dans les 0.25$ l'une de l'autre en termes de prix unitaire, et
renvoyer une liste de toutes les paires de bonbons ?
Merci, 
Mandy.
*/

with fs as ( select 	p.product_name,p.unit_price,
						p2.product_name as product_name2 ,
                        p2.unit_price as unit_price2,
						p.unit_price-p2.unit_price as price_diff
			 from	products p
			 inner join    products p2
			 on p.product_id<>p2.product_id	)
select	product_name,
		unit_price,
		product_name2,
		unit_price2,
        price_diff
from    fs
where	abs(price_diff)<0.25
and		product_name<product_name2
order by price_diff desc
;

/* 3-
Bonjour,
Notre équipe produit prévoit d’évaluer les prix de nos produits plus tard cette semaine afin de déterminer si des ajustements doivent être effectués pour l’année prochaine.
Pourriez-vous me fournir une liste de nos produits, classés du plus cher au moins cher, en indiquant pour chacun l’écart entre son prix unitaire et le prix unitaire moyen ?
Merci !
Mandy
*/ 
with fs as	(select	product_id,product_name,unit_price,
					(select round(avg(unit_price),2)
					 from products) as avg_unit_price
			 from 	products
			 order by unit_price desc)
select	product_id,
		product_name,
        unit_price,
        avg_unit_price,
		unit_price-avg_unit_price as diff_price
from fs;

/* 4-
Bonjour.
Notre équipe de gestion des stocks souhaite passer en revue les produits fabriqués par chaque usine.
Pouvez-vous me donner une liste de nos usines, avec le nom des produits qu'elles fabriquent et le nombre
de produits qu'elles fabriquent ?
Merci, Mandy.*/

select	p.factory,
		p.product_name,
        nb_prod
from 	products p
left join 	( select	factory,
						count(product_name) as nb_prod 
			  from	products 
              group by factory) as dt
on p.factory=dt.factory
order by p.factory,p.product_name;

/* 5-
Objet : Produits à bas prix unitaire
Bonjour,
L’usine de Wicked Choccy dispose de capacités de production supplémentaires, et nous aimerions savoir s’il existe des produits moins chers qu’elle pourrait fabriquer afin de contribuer à notre croissance future.
Pouvez-vous nous aider à identifier les produits dont le prix unitaire est inférieur à celui de tous les produits de Wicked Choccy ? Veuillez également préciser quelle usine les produit actuellement.
Merci !
Mandy
*/

select	product_id,
		product_name,
        factory,
        division,
        unit_price 
from products
where unit_price < ALL ( select unit_price
                         from products 
                         where factory like "wicked Choccy's" )
 ;
/* 6-
Bonjour,
Le directeur commercial souhaite obtenir une liste de nos commandes les plus importantes. En plus de lui envoyer la liste de toutes les commandes supérieures à 200 $,
pourrais-tu également lui indiquer le nombre de commandes dont le montant dépasse 200 $ ?
Merci 
Mandy*/
with	fs as (	select	o.order_id,
						o.units,
                        p.unit_price,
						o.units*p.unit_price as montant_tot_parorder
				from orders o
				left join products p 
                on o.product_id=p.product_id ),
		ss as (	select order_id,
				sum(montant_tot_parorder) as tot_amount_spent
				from fs
				group by order_id
				order by tot_amount_spent desc)
select	* from ss
where	tot_amount_spent > 200;
/* 7-
Bonjour à nouveau,
Notre équipe de gestion des stocks souhaiterait examiner les produits fabriqués par chaque usine.
Peux-tu me fournir une liste de nos usines, accompagnée des noms des produits qu’elles fabriquent et du nombre de produits qu’elles produisent ?
*/
with fs as( select	factory,
					product_name
		    from	products),
	 ss as ( select	factory,
					count(product_name)as nb_prod
			 from products
             group by factory)
select	fs.factory,
		fs.product_name,
        ss.nb_prod
from fs join ss on fs.factory=ss.factory
order by fs.factory;
/* 8-
Bonjour,
Nous disposons actuellement d’un rapport de commandes contenant les identifiants des clients, des commandes et des transactions. 
Nous aimerions ajouter une colonne supplémentaire qui indique également le numéro de transaction pour chaque client.
Pourrais-tu nous aider à faire cela en utilisant des fonctions de fenêtrage SQL (window functions) ?
Merci !
Mandy
*/
select	o.customer_id,
		o.order_id,
        o.order_date,
        o.transaction_id,
		row_number() over(partition by customer_id order by transaction_id) as transaction_number
from orders o ;

/* 9-
Bonjour,
Notre équipe produit aimerait savoir quels sont les produits les plus populaires au sein de chaque commande.
Pourrais-tu créer un champ de classement des produits qui attribue le rang 1 au produit le plus populaire d’une commande, 2 au deuxième plus populaire, et ainsi de suite ?
N’hésite pas à consulter l’aperçu des résultats pour voir à quoi devrait ressembler le classement.
Merci !
Mandy
*/
select	o.order_id,
		p.product_id,
        o.units,
		dense_rank() over(partition by order_id order by units desc  ) as product_num
from orders o 
left join products p on o.product_id=p.product_id
order by order_id,product_num
;
/* 10-
Bonjour,
Pourrais-tu me fournir précisément une liste du deuxième produit le plus populaire dans chaque commande ?
L’équipe commerciale va essayer de voir s’il est possible de les associer à d’autres produits afin d’augmenter le nombre d’unités vendues dans chaque commande.
Merci !
Mandy
*/
with	fs as (	select 	o.order_date,
						p.unit_price,
                        o.units,
                        year(order_date) as yr,
                        month(order_date) as mnth,
						p.unit_price*o.units as total_par_commande
				from products p
				join orders o on p.product_id=o.product_id
				order by yr ),
		ss as (	select	yr,
						mnth,
                        sum(total_par_commande) as total_sales_mois
				from fs
				group by yr,mnth)
select 	yr,
		mnth,
        total_sales_mois,
		sum(total_sales_mois) over(order by yr,mnth) as cumulative_sum,
		round(avg(total_sales_mois) over(order by yr,mnth rows between 5 preceding and current row),3) as six_month_avg 
from ss;  
/* 11-
Bonjour,
Nous aimerions étudier l’évolution des commandes au fil du temps pour chaque client.
Pourrais-tu créer un tableau contenant les informations suivantes :
- Chaque client et ses commandes ;
- Le nombre d’unités dans chaque commande ;
- La variation du nombre d’unités d’une commande à l’autre.
Merci !
Mandy
*/
WITH min_et_tot AS (SELECT	customer_id, 
							order_id,
                            MIN(transaction_id) as min_trans,
                            SUM(units) AS tot_unts
				FROM	 orders
				GROUP BY customer_id, order_id
				ORDER BY customer_id, min_trans),
                
	 prior_tab AS (SELECT	customer_id, 
							order_id,
                            tot_unts,
							LAG(tot_unts) OVER(PARTITION BY customer_id ORDER BY min_trans) AS prior_units
				   FROM		min_et_tot)
                
SELECT	customer_id, 
		order_id, tot_unts,
        prior_units,
		tot_unts - prior_units AS diff_units
FROM	prior_tab;
/* 12-
Bonjour,
L’équipe chargée de l’engagement client souhaite mettre en place un programme de récompenses destiné à nos 1 % de meilleurs clients.
Pourrais-tu nous fournir une liste des clients appartenant au top 1 %, classés selon le montant total qu’ils ont dépensé chez nous ?
Merci !
Mandy
*/
with	fs as (
				select  o.customer_id,
						sum(o.units * p.unit_price) as total_depense
				from    orders o
				left join products p on o.product_id = p.product_id
				group by o.customer_id
				order by total_depense desc),
		ss as (
				select  customer_id,
						total_depense,
						ntile(100) over(order by total_depense desc) as spend_pct
				from    fs)

select  *
from    ss
where   spend_pct = 1;

/* 13-
Bonjour,
Notre équipe d’études de marché souhaite connaître le nombre de clients ayant dépensé :
- Entre 0 et 10 $ sur nos produits ;
- Entre 10 et 20 $ ;
- Et ainsi de suite, par tranches de 10 $.
Pourrais-tu générer un tableau présentant cette répartition ?
Merci !
Mandy
*/
with bin as (select	o.customer_id,
					SUM(o.units * p.unit_price) as tot_depense,
					FLOOR(SUM(o.units * p.unit_price) / 10) * 10 as tot_dep_en_tranche
			 from	orders o left join products p
					on o.product_id = p.product_id
			 group by o.customer_id)
             
select	tot_dep_en_tranche,
		COUNT(customer_id) AS nombre_clients
from	bin
group by tot_dep_en_tranche
order by tot_dep_en_tranche;
/* 14-
Bonjour,
L’équipe d’études de marché souhaite effectuer une analyse approfondie des données des commandes du deuxième trimestre (Q2) 2024 dont nous disposons actuellement.
Pourrais-tu extraire ces données pour eux ?
De plus, ils ont demandé que nous ajoutions une colonne ship_date, correspondant à une date située 2 jours après la date de commande (order_date).
Merci pour ton aide !
Mandy
*/
select  order_id,
        order_date,
        date_add(order_date, interval 2 day) as date_expedition
from    orders
where   year(order_date) = 2024
and     month(order_date) between 4 and 6;
/* 15-
Bonjour,
Nous souhaitons modifier nos identifiants de produits (product_ids) afin qu'ils incluent désormais le nom de l'usine et le nom du produit.
Voici à quoi nous aimerions que le résultat ressemble.
Pourrais-tu écrire le code SQL permettant d'obtenir ce résultat ?
Merci !
Mandy
*/
with fp as ( select	factory,
					product_id,
					replace(replace(factory, "'", ""), " ", "-") as usine_nettoyee
			from    products)
select  usine_nettoyee,
        product_id,
        concat(usine_nettoyee, "-", product_id) as identifiant_usine_produit
from    fp;
/* 16-
Bonjour à nouveau,
L’équipe marketing a lancé une initiative visant à simplifier les noms de nos produits, en commençant par nos produits Wonka Bars.
Pourrais-tu supprimer le terme « Wonka Bar » de tous les noms de produits qui contiennent cette expression ?
Merci !
Mandy
*/
select  product_name,
        case
            when instr(product_name, '-') = 0 then product_name
            else substr(product_name, instr(product_name, '-') + 2)
        end as nouveau_nom_produit
from    products
order by product_name;
/* 17-
Bonjour,
Sugar Shack et The Other Factory viennent d'ajouter deux nouveaux produits auxquels aucune division n'a été attribuée.
Pour simplifier les choses, pourrais-tu remplacer ces valeurs NULL par la valeur « Other » ?
Voici un défi supplémentaire : au lieu de remplacer les valeurs par « Other », pourrais-tu leur attribuer la division la plus fréquente au sein de leur usine respective ?
Merci !
Mandy
*/
with	nombre_produits as ( select	factory,
									division,
									count(product_name) as nombre_produits
							from    products
							where   division is not null
							group by factory, division),

		classement_divisions as ( select	factory,
									division,
									nombre_produits,
									row_number() over( partition by factory order by nombre_produits desc) as rang_division
							from	nombre_produits),

		division_principale as ( select	factory,
										division
								from    classement_divisions
								where   rang_division = 1)

select  p.product_name,
        p.factory,
        p.division,
        coalesce(p.division, 'Other') as division_autre,
        coalesce(p.division, dp.division) as division_principale
from    products p
left join division_principale dp on p.factory = dp.factory
order by p.factory, p.division;
/* 18-
Bonjour,
Nous avons appris qu'un étudiant apparaît plusieurs fois dans nos dossiers d'élèves.
Pourrais-tu générer un rapport contenant la liste des étudiants et leurs adresses e-mail, tout en excluant les enregistrements des étudiants en double ?
Merci !
Stu
*/
with classement_eleves as ( select	id,
									student_name,
									email,
									row_number() over (partition by student_name order by id desc) as numero_eleve
							from    students)
select  id,
        student_name,
        email
from    classement_eleves
where   numero_eleve = 1;
/* 19-
Bonjour à nouveau,
Pourrais-tu créer un rapport présentant, pour chaque étudiant, sa meilleure note obtenue pendant le semestre, ainsi que la classe dans laquelle il a obtenu cette note ?
Merci !
Stu
*/
select  id,
        student_name,
        class_name,
        final_grade
from (select	s.id,
				s.student_name,
				sg.class_name,
				sg.final_grade,
				dense_rank() over (partition by s.student_name order by sg.final_grade desc) as rang_note
		from    students s
		left join student_grades sg
				on s.id = sg.student_id) as classement_notes
where rang_note = 1;
/* 20-
Bonjour,
Pourrais-tu nous aider à créer un tableau récapitulatif présentant la note moyenne pour chaque département et chaque niveau scolaire ?
Merci pour toute ton aide cette semaine !
Stu
*/
select  sg.department,
        round(avg(case when s.grade_level = 9 then sg.final_grade end)) as seconde,
        round(avg(case when s.grade_level = 10 then sg.final_grade end)) as premiere,
        round(avg(case when s.grade_level = 11 then sg.final_grade end)) as terminale,
        round(avg(case when s.grade_level = 12 then sg.final_grade end)) as niveau_12
from    students s
left join student_grades sg
        on s.id = sg.student_id
where   sg.department is not null
group by sg.department
order by sg.department;
/* 21-
Bonjour à nouveau,
Nous avons une dernière demande à te faire.
Pourrais-tu nous aider à générer un rapport présentant :
- Le chiffre d'affaires total pour chaque mois ;
- La somme cumulée des ventes ;
- La moyenne mobile des ventes sur six mois.
Merci pour toute ton aide au cours du mois dernier !
Mandy
*/
with ventes_mensuelles as (select	year(o.order_date) as annee,
									month(o.order_date) as mois,
									sum(o.units * p.unit_price) as ventes_totales
							from    orders o
							left join products p on o.product_id = p.product_id
							group by year(o.order_date), month(o.order_date))
select  annee,
        mois,
        ventes_totales,
        sum(ventes_totales) over (order by annee, mois) as ventes_cumulees,
        round(avg(ventes_totales) over (order by annee, mois rows between 5 preceding and current row),2) as moyenne_mobile_6_mois
from    ventes_mensuelles;