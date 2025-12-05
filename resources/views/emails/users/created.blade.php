@component('mail::message')
    # Bienvenue {{ $user->prenom }} 👋

    Votre compte a été créé avec succès sur la plateforme RH.

    Voici vos informations de connexion :

    - **Email :** {{ $user->email }}
    - **Mot de passe :** {{ $plainPassword }}

    Merci et bienvenue à bord !
    L’équipe RH 🌿
@endcomponent
