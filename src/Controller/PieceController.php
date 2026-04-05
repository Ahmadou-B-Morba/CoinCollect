<?php

namespace App\Controller;

use App\Entity\Piece;
use App\Form\PieceType;
use App\Repository\PieceRepository;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;
use Symfony\Component\Security\Http\Attribute\IsGranted;
use App\Repository\VersionRepository;
use App\Entity\Version;

#[Route('/piece')]
final class PieceController extends AbstractController
{
    #[Route(name: 'app_piece_index', methods: ['GET'])]
    public function index(PieceRepository $pieceRepository): Response
    {
        return $this->render('piece/index.html.twig', [
            'pieces' => $pieceRepository->findAll(),
        ]);
    }

    #[Route('/new', name: 'app_piece_new', methods: ['GET', 'POST'])]
    #[IsGranted('ROLE_USER')]
    public function new(Request $request, EntityManagerInterface $entityManager, PieceRepository $pieceRepository): Response
    {
        $piece = new Piece();
        $form = $this->createForm(PieceType::class, $piece);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {

            $piece->setCreatedBy($this->getUser());

            $entityManager->persist($piece);
            $entityManager->flush();

            $version = $form->get('version')->getData();
            $version->setPieceId($piece);

            $entityManager->persist($version);
            $entityManager->flush();

            return $this->redirectToRoute('app_piece_new', [], Response::HTTP_SEE_OTHER);
        }

        return $this->render('piece/new.html.twig', [
            'piece' => $piece,
            'form' => $form,
            'pieces' => $pieceRepository->findBy(['createdBy' => $this->getUser()]),        ]);
    }

    #[Route('/{id}', name: 'app_piece_show', methods: ['GET'])]
    public function show(Piece $piece): Response
    {
        return $this->render('piece/show.html.twig', [
            'piece' => $piece,
        ]);
    }

#[Route('/{id}/edit', name: 'app_piece_edit', methods: ['GET', 'POST'])]
#[IsGranted('ROLE_USER')]
public function edit(Request $request, Piece $piece, EntityManagerInterface $entityManager, VersionRepository $versionRepository): Response
{
    // Charger la version existante liée à cette pièce
    $version = $versionRepository->findOneBy(['piece_id' => $piece]);
    
    $form = $this->createForm(PieceType::class, $piece);
    
    // Pré-remplir le sous-formulaire version avec les données existantes
    if ($version) {
        $form->get('version')->setData($version);
    }
    
    $form->handleRequest($request);

    if ($form->isSubmitted() && $form->isValid()) {
        // Mettre à jour la version existante ou en créer une nouvelle
        if (!$version) {
            $version = new Version();
            $version->setPieceId($piece);
        }

        $versionData = $form->get('version')->getData();
        $version->setVersType($versionData->getVersType());
        $version->setVersDescrip($versionData->getVersDescrip());
        $version->setVersMassPc($versionData->getVersMassPc());
        $version->setVersDiamPc($versionData->getVersDiamPc());
        $version->setVersMetPc($versionData->getVersMetPc());
        $version->setVersTrancPc($versionData->getVersTrancPc());
        $version->setVersEdLim($versionData->isVersEdLim());
        $version->setPaysId($versionData->getPaysId());

        $entityManager->persist($version);
        $entityManager->flush();

        return $this->redirectToRoute('app_piece_index', [], Response::HTTP_SEE_OTHER);
    }

    return $this->render('piece/edit.html.twig', [
        'piece' => $piece,
        'form' => $form,
    ]);
}

    #[Route('/{id}', name: 'app_piece_delete', methods: ['POST'])]
    public function delete(Request $request, Piece $piece, EntityManagerInterface $entityManager): Response
    {
        if ($this->isCsrfTokenValid('delete'.$piece->getId(), $request->getPayload()->getString('_token'))) {
            $entityManager->remove($piece);
            $entityManager->flush();
        }

        return $this->redirectToRoute('app_piece_index', [], Response::HTTP_SEE_OTHER);
    }
}
