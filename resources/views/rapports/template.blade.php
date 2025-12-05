<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Rapport PDF</title>
    <style>
        body { font-family: DejaVu Sans, sans-serif; margin: 40px; }
        h1 { color: #333; text-align: center; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #999; padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; }
    </style>
</head>
<body>
<h1>
    Rapport de {{ optional($rapport->employe->user)->nom }} {{ optional($rapport->employe->user)->prenom }}
</h1>

<p>Période : {{ $rapport->periode_debut }} → {{ $rapport->periode_fin }}</p>
<p>Type de rapport : {{ $rapport->type }}</p>

<h3>Liste des demandes</h3>
<table>
    <thead>
    <tr>
        <th>Date début</th>
        <th>Date fin</th>
        <th>Statut</th>
    </tr>
    </thead>
    <tbody>
    @forelse($demandes as $d)
        <tr>
            <td>{{ $d->date_debut }}</td>
            <td>{{ $d->date_fin }}</td>
            <td>{{ $d->statut }}</td>
        </tr>
    @empty
        <tr>
            <td colspan="3" style="text-align:center;">Aucune demande trouvée</td>
        </tr>
    @endforelse
    </tbody>
</table>
</body>
</html>
