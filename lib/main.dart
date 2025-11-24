import 'package:flutter/material.dart';

void main() {
  runApp(const CrimeBookStoreApp());
}

class CrimeBookStoreApp extends StatelessWidget {
  const CrimeBookStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CrimeSpotter',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF050816),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFC857),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const CrimeHomePage(),
    );
  }
}

class CrimeHomePage extends StatefulWidget {
  const CrimeHomePage({super.key});

  @override
  State<CrimeHomePage> createState() => _CrimeHomePageState();
}

class _CrimeHomePageState extends State<CrimeHomePage> {
  int _selectedMenuIndex = 0;

  final List<String> _topMenu = const [
    "Best Sellers",
    "New to You",
    "New Releases",
    "Most Wanted",
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF050816),
        elevation: 0,
        title: const Text(
          """If you're a victim of hate crime,Don't suffer in silence.
          """,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            backgroundColor: Colors.black,
            color: Colors.grey,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(_topMenu.length, (index) {
                    final isSelected = _selectedMenuIndex == index;
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: ChoiceChip(
                        label: Text(_topMenu[index]),
                        selected: isSelected,
                        onSelected: (_) {
                          setState(() => _selectedMenuIndex = index);
                        },
                        labelStyle: TextStyle(
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.w500,
                          color: isSelected
                              ? Colors.black
                              : theme.colorScheme.onSurface,
                        ),
                        selectedColor: const Color(0xFFFFC857),
                        backgroundColor: const Color(0xFF111827),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                          side: BorderSide(
                            color: isSelected
                                ? const Color(0xFFFFC857)
                                : Colors.grey.shade700,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 18),

              const SizedBox(height: 10),

              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;
                    int crossAxisCount;
                    if (width >= 1200) {
                      crossAxisCount = 4;
                    } else if (width >= 800) {
                      crossAxisCount = 3;
                    } else {
                      crossAxisCount = 2;
                    }

                    return GridView.builder(
                      padding: EdgeInsets.zero,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        mainAxisSpacing: 20,
                        crossAxisSpacing: 20,
                        childAspectRatio: 3 / 4,
                      ),
                      itemCount: _crimeCategories.length,
                      itemBuilder: (context, index) {
                        final cat = _crimeCategories[index];
                        void handleTap() {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BookDetailPage(category: cat),
                            ),
                          );
                        }

                        return CrimeCategoryCard(
                          category: cat,
                          onTap: handleTap,
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CrimeCategoryCard extends StatelessWidget {
  final CrimeCategory category;
  final VoidCallback onTap;

  const CrimeCategoryCard({
    super.key,
    required this.category,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap, 
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: category.colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.35),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Image.network(
                    category.imageUrl,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Positioned(
                top: 10,
                left: 12,
                child: Text(
                  category.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              Positioned(
                bottom: 36,
                right: 12,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.visibility,
                        size: 14,
                        color: Colors.white70,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        "${category.count} views",
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 8,
                right: 8,
                left: 8,
                child: SizedBox(
                  height: 32,
                  child: ElevatedButton(
                    onPressed: onTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFC857),
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                      padding: EdgeInsets.zero,
                    ),
                    child: const Text(
                      "Want to read",
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class BookDetailPage extends StatelessWidget {
  final CrimeCategory category;

  const BookDetailPage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(category.title),
        backgroundColor: const Color(0xFF050816),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: category.colors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    category.imageUrl,
                    height: 260,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            Text(
              category.title,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),

            Text(
              "${category.count} views in this category",
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey[300],
              ),
            ),
            const SizedBox(height: 16),

            Text(
              category.description,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey[200],
                height: 1.4,
              ),
            ),

            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF111827),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                "TODO: Add list of books, price, author info, etc. for this category.",
                style: TextStyle(color: Colors.white70),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class CrimeCategory {
  final String title;
  final List<Color> colors;
  final String imageUrl;
  final int count;
  final String description;

  CrimeCategory({
    required this.title,
    required this.colors,
    required this.imageUrl,
    required this.count,
    required this.description,
  });
}

final List<CrimeCategory> _crimeCategories = [
  CrimeCategory(
    title: "CyberCrime",
    colors: [
      const Color(0xFFB91C1C),
      const Color(0xFF4B0000),
    ],
    imageUrl:
    "lib/images/Cybercrime.jpeg",
    count: 42,
    description:
        """When cybercriminals go global, our response must be international.In the Crime in India 2023 report published by the National Crime Records Bureau (NCRB), it was the section on cybercrime that caused the most shock and alarm. The offence figures relating to cybercrime were staggering in the year-on-year figures, showing a substantial increase of 31.2% in registered offences in registered crimes. The number of cases increased from 65,893 (2022) to 86,128 (2023) in total cyber offences, with the greatest offence counts in online financial fraud, sexual exploitation, and identity theft (NCRB, p. 392). These staggering numbers confirmed citizens’ suspicions, already suspected, that the digital economics of being in India meant a fast-increasing, unsafe environment for everyday life. There was also another story behind the other numbers that were told by the report, one of institutional underreporting, bureaucratic silence, and a vacuity where online harm does not lead to legal recourse.
       Examples of cybercrime
Here are some famous examples of different types of cybercrime attack used by cybercriminals:

1. Malware attacks
A malware attack is where a computer system or network is infected with a computer virus or other type of malware. A computer compromised by malware could be used by cybercriminals for several purposes. These include stealing confidential data, using the computer to carry out other criminal acts, or causing damage to data.

A famous example of a malware attack was the WannaCry ransomware attack, a global cybercrime committed in May 2017. WannaCry is a type of ransomware, malware used to extort money by holding the victim’s data or device to ransom. The ransomware targeted a vulnerability in computers running Microsoft Windows.

When the WannaCry ransomware attack hit, 230,000 computers were affected across 150 countries. Users were locked out of their files and sent a message demanding that they pay a Bitcoin ransom to regain access.

Worldwide, the WannaCry cybercrime is estimated to have caused 4 dollars billion in financial losses. To this day, the attack stands out for its sheer size and impact.
2. Double extortion ransomware attacks
In recent years, ransomware has evolved into a more aggressive form known as double extortion. In these attacks, cybercriminals not only encrypt a victim's data but also exfiltrate it before the encryption process. This stolen data is then used as leverage: if the ransom isn't paid, the attackers threaten to publish the sensitive information. A notable example is the Cl0p ransomware group, which targeted multinational corporations and government bodies by exploiting vulnerabilities in widely used file transfer tools. Victims were faced with the dual threat of data leaks and operational disruption — a powerful tactic that significantly increased ransom compliance rates.

3. Phishing
A phishing campaign is when spam emails, or other forms of communication, are sent with the intention of tricking recipients into doing something that undermines their security. Phishing campaign messages may contain infected attachments or links to malicious sites, or they may ask the receiver to respond with confidential information.

A famous example of a phishing scam took place during the World Cup in 2018. According to our report, 2018 Fraud World Cup , the World Cup phishing scam involved emails that were sent to football fans. These spam emails tried to entice fans with fake free trips to Moscow, where the World Cup was being hosted. People who opened and clicked on the links contained in these emails had their personal data stolen. 

Another type of phishing campaign is known as spear-phishing. These are targeted phishing campaigns which try to trick specific individuals into jeopardizing the security of the organization they work for. 

Unlike mass phishing campaigns, which are very general in style, spear-phishing messages are typically crafted to look like messages from a trusted source. For example, they are made to look like they have come from the CEO or the IT manager. They may not contain any visual clues that they are fake.

Cybercriminals are also beginning to leverage AI tools to craft more convincing phishing messages. These tools can imitate writing styles, generate flawless grammar, and even mimic familiar communication patterns. Combined with data collected from social media, this enables highly personalized attacks that are difficult to detect.

In addition, attackers use AI to automate and scale attacks — such as scanning for vulnerabilities or deploying malware across multiple targets — reducing effort while increasing reach.

4. Smishing and vishing attacks
Smishing (SMS phishing) and vishing (voice phishing) are on the rise, targeting users through text messages and phone calls instead of email. These scams often impersonate banks, delivery services, or government agencies to trick recipients into revealing sensitive data or clicking malicious links.

One example involves SMS messages claiming a package delivery requires customs payment, leading to a fake payment form that harvests credit card details. In vishing, attackers may pose as tech support or law enforcement, pressuring victims to share login credentials or transfer funds.

5. Attacks on critical infrastructure
Cybercriminals increasingly target essential services such as healthcare, energy, and transportation systems. These attacks can cause widespread disruption and put lives at risk. A prominent example is the Colonial Pipeline attack in 2021, where ransomware crippled fuel delivery across the southeastern United States, prompting emergency responses and temporary fuel shortages. Hospitals, water treatment facilities, and public transit networks could also be affected by similar threats, underlining the societal impact of cybercrime beyond financial loss.

6. Crime-as-a-Service (CaaS)
A major development in the cybercrime ecosystem is the emergence of Crime-as-a-Service (CaaS) platforms. These dark web marketplaces allow anyone — regardless of technical skill — to purchase ready-made tools and services such as ransomware kits, phishing campaigns, credential dumps, and DDoS-for-hire. This “cybercrime economy” has dramatically lowered the barrier to entry for aspiring attackers and is fueling the rapid growth and professionalization of cybercrime networks.

7. Distributed DoS attacks
Distributed DoS attacks (DDoS) are a type of cybercrime attack that cybercriminals use to bring down a system or network. Sometimes connected IoT (Internet of Things) devices are used to launch DDoS attacks. A DDoS attack overwhelms a system by using one of the standard communication protocols it uses to spam the system with connection requests. Cybercriminals who are carrying out cyberextortion may use the threat of a DDoS attack to demand money. Alternatively, a DDoS may be used as a distraction tactic while another type of cybercrime takes place. A famous example of this type of attack is the 2017 DDoS attack on the UK National Lottery website. This brought the lottery’s website and mobile app offline, preventing UK citizens from playing. The reason behind the attack remains unknown, however, it is suspected that the attack was an attempt to blackmail the National Lottery.
Impact of cybercrime
Generally, cybercrime and cyberattacks have continued to rise in the last years. According to a study by Cybersecurity Ventures, in 2023, a cyberattack occurred every 39 seconds, equating to over 2,200 incidents per day. This represents an increase from 2022, when an incident occurred every 44 seconds.

The "State of Cybersecurity Resilience 2023" report by Accenture, based on a survey of 3,000 security and business executives from large organizations, also confirms the persistent threat of cyberattacks. Particularly concerning is the rise in ransomware attacks, which, according to a report by WatchGuard, saw a 95% increase in 2023 compared to the previous year. This surge in attacks affects not only businesses but also individuals, as many companies store sensitive data and personal information from customers.

Financial, operational, and reputational damage
A single cyberattack — whether a data breach, malware infection, ransomware, or DDoS attack — can have devastating financial and reputational consequences.

Based on the latest data from the Hiscox Cyber Readiness Report 2024, the impact of cyberattacks on businesses has significantly increased. The report reveals that 67% of companies experienced a cyberattack in the past 12 months, with the same percentage reporting an increase in cyber incidents compared to the previous year.

The impact often extends beyond direct financial loss. Nearly 47% of affected businesses struggled to attract new customers, 43% lost existing ones, and 38% suffered reputational damage through negative media coverage.

Cybercrime doesn’t only harm companies — individuals can also face serious consequences, including identity fraud, financial loss, and erosion of trust.

Targeting of SMEs and supply chain vulnerabilities
Small and medium-sized businesses (SMEs) and remote infrastructures have become key targets, especially since the shift to widespread remote work during the COVID-19 pandemic. Many of these organizations lack robust cybersecurity defenses, making them vulnerable to ransomware, phishing, and supply chain attacks.

Cybercriminals increasingly exploit trusted third-party vendors to infiltrate multiple victims at once — a tactic known as supply chain attacks. Incidents like the SolarWinds and Kaseya breaches demonstrate how a single compromised provider can impact thousands of downstream businesses. According to Hiscox, nearly one in five SMEs believe that a successful cyberattack would likely force them to shut down entirely, highlighting the urgent need for stronger cybersecurity across the supply chain.

Global response and cybersecurity legislation
As cyber threats grow in scale and sophistication, international cooperation and regulation have become essential. Organizations like Europol, Interpol, and the United Nations now play an active role in coordinating cross-border cybercrime investigations. Countries have also introduced new legislation to strengthen digital defenses. The EU's NIS2 Directive and global frameworks like the Budapest Convention on Cybercrime are examples of evolving legal structures aimed at improving response and resilience. These efforts also place greater responsibility on companies to protect data and report breaches quickly.

How to report a cybercrime
Australia:  The Australian Cyber Security Centre has information about how to report a cybercrime here.

Europe: Europol has a useful website here which collates the relevant cybercrime reporting links for each EU member state.

Hong Kong: Anti-Deception Coordination Centre (Hong Kong)

India: Visit Cyber Crime Portal

New Zealand: Report cybercrime on Netsafe (New Zealand)

South Africa: Report a Cybercrime in South Africa

Saudi Arabia: Visit https://nca.gov.sa/en/ and report cybercrime in Saudi Arabia

Thailand: Contact Thai Hotline in Thailand

UAE: You can find information about how to report cybercrime in the UAE on this official website here.

United Kingdom: Contact Action Fraud as soon as possible – find out more on their website here.

How to protect yourself against cybercrime
Given its prevalence, you may be wondering how to stop cybercrime? Here are some sensible tips to protect your computer and your personal data from cybercrime:

1. Keep software and operating system updated
Keeping your software and operating system up to date ensures that you benefit from the latest

security patches to protect your computer.

2. Use anti-virus software and keep it updated
Using anti-virus or a comprehensive internet security solution like Kaspersky Premium is a smart way to protect your system from attacks. Anti-virus software allows you to scan, detect and remove threats before they become a problem. Having this protection in place helps to protect your computer and your data from cybercrime, giving you piece of mind. Keep your antivirus updated to receive the best level of protection.

3. Use strong passwords
Be sure to use strong passwords that people will not guess and do not record them anywhere. Or use a reputable password manager to generate strong passwords randomly to make this easier.

4. Never open attachments in spam emails
A classic way that computers get infected by malware attacks and other forms of cybercrime is via email attachments in spam emails. Never open an attachment from a sender you do not know.

5. Do not click on links in spam emails or untrusted websites
Another way people become victims of cybercrime is by clicking on links in spam emails or other messages, or unfamiliar websites. Avoid doing this to stay safe online.

6. Do not give out personal information unless secure
Never give out personal data over the phone or via email unless you are completely sure the line or email is secure. Make certain that you are speaking to the person you think you are. 

7. Contact companies directly about suspicious requests
If you are asked for personal information or data from a company who has called you, hang up. Call them back using the number on their official website to ensure you are speaking to them and not a cybercriminal. Ideally, use a different phone because cybercriminals can hold the line open. When you think you’ve re-dialed, they can pretend to be from the bank or other organization that you think you are speaking to.

8. Be mindful of which website URLs you visit
Keep an eye on the URLs you are clicking on. Do they look legitimate? Avoid clicking on links with unfamiliar or URLs that look like spam. If your internet security product includes functionality to secure online transactions, ensure it is enabled before carrying out financial transactions online.

9. Keep an eye on your bank statements
Spotting that you have become a victim of cybercrime quickly is important. Keep an eye on your bank statements and query any unfamiliar transactions with the bank. The bank can investigate whether they are fraudulent.
        """
        ,
  ),
  CrimeCategory(
    title: "Murder",
    colors: [
      const Color(0xFF111827),
      const Color(0xFF1F2937),
    ],
    imageUrl:
       "lib/images/Murder.jpeg", 
    count: 58,
    description:
        """
When murder rates rise, the implications extend far beyond individual tragedy to the stability of society itself. In the Crime in India 2023 report published by the National Crime Records Bureau (NCRB), the section on homicide revealed deeply unsettling patterns. The figures showed a year-on-year increase of 5.6% in registered murder offences, climbing from 28,522 cases in 2022 to 30,131 in 2023. The most common motives recorded were personal vendetta, property disputes, and domestic conflicts, though organized crime and gang-related killings also contributed significantly (NCRB, p. 215). These numbers reinforced public fears that everyday disputes in India too often escalate into lethal violence, reflecting broader social tensions and weak conflict-resolution mechanisms. Beneath the statistics lies another narrative: one of systemic underreporting, delayed investigations, and communities where justice is unevenly delivered. The report highlights how the persistence of murder crimes underscores gaps in policing, judicial responsiveness, and social safeguards, leaving citizens with a sense of vulnerability in both private and public spaces.
    Examples of Murder Crimes
Here are some famous examples of different types of murder crimes committed across the world:
1. 	Premeditated Murder
Premeditated murder is when a killing is planned in advance, often with clear intent and preparation. These crimes are considered the most serious because of the deliberate nature of the act.
A famous example is the assassination of John Lennon in 1980. Mark David Chapman planned the murder, waited outside Lennon’s apartment in New York, and shot him multiple times. The killing shocked the world and highlighted how premeditation can turn obsession into tragedy.
2. 	Felony Murder
Felony murder occurs when a killing takes place during the commission of another serious crime, such as robbery or arson. Even if the death was unintended, perpetrators can be charged with murder.
An example is the 1994 murder of Polly Klaas in California, where Richard Allen Davis kidnapped and killed her during a burglary. The case drew national attention and led to stricter sentencing laws in the United States.
3. 	Domestic Murder
Domestic murders involve killings within families or intimate relationships, often linked to disputes, abuse, or jealousy.
A notable case is the murder of Reeva Steenkamp in 2013 by South African athlete Oscar Pistorius. He shot her through a bathroom door, claiming he mistook her for an intruder. The trial became one of the most publicized domestic murder cases in recent history.
4. 	Serial Murder
Serial murder refers to the killing of multiple victims over time, usually with a psychological or pathological motive.
One infamous example is Ted Bundy, who confessed to killing more than 30 women across several U.S. states in the 1970s. His crimes revealed how serial killers exploit trust and opportunity, leaving a lasting impact on criminology and public fear.
5. 	Mass Murder
Mass murder involves killing multiple people in a single incident, often in public spaces.
A tragic example is the 2011 Norway attacks carried out by Anders Behring Breivik, who killed 77 people in coordinated bombings and shootings. The event underscored the devastating impact of ideologically driven violence.
6. 	Honor Killing
Honor killings occur when family members kill someone (often a woman) to “restore” perceived family honor, usually tied to cultural or social norms.
An example is the 2002 case of Fadime Şahindal in Sweden, murdered by her father after speaking publicly against honor-based violence. Her death sparked international debate on cultural practices and women’s rights.
7. 	Contract Killing (Hitman Murders)
Contract killings are murders carried out for payment, often linked to organized crime.
A famous case is the murder of journalist Don Bolles in 1976, who was killed by a car bomb in Arizona while investigating organized crime. His death highlighted the dangers of contract killings tied to corruption and criminal networks.    
     Impact of Murder Crimes
Generally, murder crimes continue to pose one of the most severe threats to public safety worldwide. According to the United Nations Office on Drugs and Crime (UNODC), there were approximately 458,000 homicides globally in 2022, with the highest rates recorded in Latin America and parts of Africa【source: UNODC Global Study on Homicide】. These figures reveal not only the persistence of lethal violence but also its deep social roots in inequality, organized crime, and domestic conflict.
   
        The State of Homicide and Violent Crime 2023
The Global Study on Homicide 2023 by the United Nations Office on Drugs and Crime (UNODC), based on data from over 150 countries, confirms the persistent threat of lethal violence worldwide. Particularly concerning is the rise in gang-related killings and firearm homicides, which, according to UNODC, saw a 9% increase in 2023 compared to the previous year. This surge affects not only communities but also institutions, as murder undermines public trust, destabilizes economies, and erodes social cohesion.
      Social, economic, and reputational damage
A single murder — whether domestic homicide, gang-related killing, or organized crime assassination — can have devastating social and economic consequences. Based on the latest UNODC homicide data, the impact of murders on communities has significantly increased. The report reveals that 458,000 people were victims of homicide globally in 2022, with the majority concentrated in Latin America, Africa, and parts of Asia.
The impact often extends beyond the immediate loss of life. Families suffer long-term trauma, communities lose social stability, and governments face reputational damage when violence is perceived as unchecked. Nearly 40% of homicide victims worldwide are under 30 years old, highlighting the generational impact of murder on education, employment, and future development.
Murder doesn’t only harm communities — individuals can also face serious consequences, including psychological trauma, financial hardship from losing breadwinners, and erosion of trust in institutions meant to protect them.
      Targeting of vulnerable groups and environments
Certain groups and environments have become key targets of homicide. Women are disproportionately affected by intimate partner and domestic murders, with UNODC reporting that nearly 50,000 women were killed by family members in 2022. Young men, meanwhile, are the most frequent victims of gang-related and street killings, often linked to organized crime and drug trafficking.
Murder also increasingly exploits vulnerable environments such as urban slums, conflict zones, and areas with weak policing. Incidents like cartel violence in Mexico or militia killings in parts of Africa demonstrate how organized groups can destabilize entire regions. According to UNODC, homicide rates in some Central American countries exceed 40 per 100,000 inhabitants, among the highest in the world, leaving communities trapped in cycles of fear and instability.
      Global response and homicide legislation
As murder crimes grow in scale and sophistication, international cooperation and regulation have become essential. Organizations like Interpol, Europol, and the United Nations now play an active role in coordinating cross-border homicide investigations, especially in cases involving organized crime and terrorism. Countries have also introduced new legislation to strengthen criminal justice systems.
Examples include the European Union’s Victims’ Rights Directive, which ensures support for families of homicide victims, and global frameworks like the UN Convention against Transnational Organized Crime, which target cross-border killings linked to cartels and gangs. These efforts place greater responsibility on governments to prevent violence, prosecute offenders, and provide support to victims’ families.
How to report a murder crime
• 	Australia: Report directly to local police or the Australian Federal Police.
• 	Europe: Europol provides coordination links for homicide investigations across EU member states.
• 	India: Report to the nearest police station; homicide cases are handled under the Indian Penal Code.
• 	South Africa: Report to the South African Police Service (SAPS).
• 	United Kingdom: Contact local police immediately; homicide cases are investigated by specialized units.
• 	United States: Report to local law enforcement or the FBI in cases involving organized crime.
• 	Latin America: Countries like Mexico and Brazil have specialized homicide units within federal police forces.
      How to protect yourself against murder crimes
Given its prevalence, you may be wondering how to reduce the risk of homicide. Here are some sensible tips to protect yourself and your community:
• 	Avoid high-risk environments such as gang-dominated areas or unsafe nightlife districts.
• 	Strengthen community ties — neighborhoods with active social networks report lower homicide rates.
• 	Support domestic violence prevention programs, as many murders occur within families.
• 	Advocate for stronger policing and judicial accountability in your region.
• 	Stay informed about local crime trends and adjust routines accordingly.
        """,
  ),
  CrimeCategory(
    title: "Identity Fraud",
    colors: [
      const Color(0xFF0F172A),
      const Color(0xFF1E293B),
    ],
    imageUrl:
     "lib/images/IdentityFraud.jpeg",  
    count: 31,
    description:
        """
When identity fraud spreads across borders, the response must likewise be international. In the Crime in India 2023 report published by the National Crime Records Bureau (NCRB), it was the section on identity-related offences that revealed alarming trends. The figures showed a substantial year-on-year increase of 27.5% in registered identity fraud cases, rising from 9,845 in 2022 to 12,560 in 2023. The greatest offence counts were linked to financial impersonation, misuse of Aadhaar and PAN credentials, and fraudulent online transactions (NCRB, p. 417). These staggering numbers confirmed citizens’ fears that the growing digitization of everyday life in India has created fertile ground for impersonation and fraud, leaving individuals vulnerable to financial loss and reputational harm. Behind the statistics lies another troubling narrative: widespread underreporting, bureaucratic inertia, and gaps in legal recourse, where victims of identity theft often struggle to restore their credit, reclaim their accounts, or receive timely justice.
        Examples of Identity Fraud
Here are some famous examples of different types of identity fraud committed across the world:
- Synthetic Identity Fraud
Synthetic identity fraud occurs when criminals combine real and fake information to create entirely new identities. These identities are then used to open bank accounts, apply for loans, or commit other financial crimes.
A famous example is the large-scale synthetic identity fraud uncovered in the United States in 2019, where fraudsters used fabricated Social Security numbers to obtain millions in credit, exposing weaknesses in financial verification systems.
- Account Takeover Fraud
Account takeover happens when fraudsters gain access to an existing account, often through stolen credentials or phishing. They then use the account to make unauthorized transactions or steal funds.
An example is the 2020 Twitter hack, where attackers took over high-profile accounts, including those of Barack Obama and Elon Musk, to promote a cryptocurrency scam. The incident highlighted the risks of weak authentication measures.
- Impersonation Fraud
Impersonation fraud involves criminals pretending to be someone else to gain access to services, benefits, or financial resources.
A notable case occurred in the UK in 2016, when fraudsters impersonated senior executives through email to trick employees into transferring millions of pounds to fraudulent accounts — a scheme known as “CEO fraud.”
- Medical Identity Theft
Medical identity theft occurs when someone uses another person’s personal information to obtain healthcare services or prescription drugs.
One infamous example is the 2012 case in Florida, where a fraud ring stole patient records to bill Medicare for fake treatments, costing the system millions and leaving victims with corrupted medical histories.
- Tax Identity Fraud
Tax identity fraud happens when criminals use stolen personal information to file false tax returns and claim refunds.
A tragic example is the IRS tax fraud wave in 2015, where thousands of U.S. citizens discovered their refunds had already been stolen by fraudsters using their Social Security numbers.
- Child Identity Theft
Child identity theft occurs when a minor’s personal information is stolen and used to create fraudulent accounts.
An example is the 2011 case in Arizona, where a fraudster used a child’s Social Security number to open credit lines, leaving the victim with ruined credit before reaching adulthood.
- Biometric Spoofing Fraud
Biometric spoofing involves criminals faking fingerprints, facial recognition, or voice authentication to bypass security systems.
A famous case was reported in 2019, when hackers used a 3D-printed fingerprint to unlock a smartphone, demonstrating vulnerabilities in biometric security and raising global concerns about reliance on such systems.
The State of Identity Fraud 2023–2024
The Identity Fraud Report 2024 by Javelin Strategy & Research, based on surveys of thousands of consumers across multiple countries, confirms the persistent and evolving threat of identity theft. Particularly concerning is the rise in synthetic identity fraud, where criminals combine real and fake information to create new identities. According to TransUnion, synthetic identity fraud increased by 33% in 2023 compared to the previous year, making it one of the fastest-growing financial crimes worldwide. This surge affects not only banks and businesses but also individuals, as personal data is increasingly stored and shared across digital platforms.
  Financial, operational, and reputational damage
A single case of identity fraud — whether through account takeover, synthetic identity creation, or stolen credentials — can have devastating financial and reputational consequences. Based on the latest Javelin data, identity fraud losses reached 23 dollars billion globally in 2023, up from 20 dollars billion in 2022.
The impact often extends beyond direct financial loss. Victims frequently spend months or years repairing their credit, disputing fraudulent charges, and restoring their reputations. Nearly 40% of victims reported difficulty obtaining new credit, 35% experienced emotional stress, and 28% suffered reputational damage when employers or institutions questioned their financial integrity.
Identity fraud doesn’t only harm individuals — businesses also face serious consequences, including regulatory fines, customer attrition, and erosion of trust.
Targeting of vulnerable groups and environments
Certain groups and environments have become key targets of identity fraud. Young adults and the elderly are disproportionately affected:
• 	Young adults often fall victim through social media oversharing and phishing scams.
• 	Elderly individuals are targeted through phone scams, impersonation, and fraudulent medical billing.
Identity fraud also increasingly exploits vulnerable environments such as remote work infrastructures, online marketplaces, and healthcare systems. Incidents like the Equifax breach and large-scale credential leaks demonstrate how a single compromised database can expose millions of identities at once. According to Experian, nearly 1 in 4 consumers globally experienced some form of identity compromise in 2023, highlighting the scale of the problem.
Global response and identity fraud legislation
As identity fraud grows in scale and sophistication, international cooperation and regulation have become essential. Organizations like Europol, Interpol, and the United Nations now coordinate cross-border investigations into identity theft rings. Countries have also introduced new legislation to strengthen consumer protections.
Examples include the EU’s General Data Protection Regulation (GDPR), which enforces strict data handling rules, and the U.S. Identity Theft and Assumption Deterrence Act, which criminalizes identity theft at the federal level. These frameworks place greater responsibility on companies to safeguard personal data, notify victims quickly, and implement stronger authentication systems.
How to report identity fraud
• 	Australia: Report to the Australian Cyber Security Centre or IDCARE.
• 	Europe: Europol provides links to national fraud reporting agencies.
• 	India: Report to the Cyber Crime Portal under the Ministry of Home Affairs.
• 	South Africa: Contact the South African Fraud Prevention Service (SAFPS).
• 	United Kingdom: Report to Action Fraud, the UK’s national fraud reporting center.
• 	United States: File a report with the Federal Trade Commission (FTC) and local police.
• 	Canada: Report to the Canadian Anti-Fraud Centre.
How to protect yourself against identity fraud
Given its prevalence, you may be wondering how to reduce the risk of identity theft. Here are some sensible tips:
• 	Use strong, unique passwords and enable multi-factor authentication.
• 	Monitor your credit reports regularly for suspicious activity.
• 	Avoid oversharing personal information on social media.
• 	Shred physical documents containing sensitive data before disposal.
• 	Be cautious of unsolicited emails, texts, or calls requesting personal information.
• 	Use secure networks when accessing financial accounts online.
        """,
  ),
  
];
