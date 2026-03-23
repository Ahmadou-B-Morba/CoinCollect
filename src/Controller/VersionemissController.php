<?php

namespace App\Controller;

use App\Entity\VersionEmiss;
use App\Form\VersionEmissType;
use App\Repository\VersionEmissRepository;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

#[Route('/versionemiss')]
final class VersionemissController extends AbstractController
{
    #[Route(name: 'app_versionemiss_index', methods: ['GET'])]
    public function index(VersionEmissRepository $versionEmissRepository): Response
    {
        return $this->render('versionemiss/index.html.twig', [
            'version_emisses' => $versionEmissRepository->findAll(),
        ]);
    }

    #[Route('/new', name: 'app_versionemiss_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $entityManager): Response
    {
        $versionEmiss = new VersionEmiss();
        $form = $this->createForm(VersionEmissType::class, $versionEmiss);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->persist($versionEmiss);
            $entityManager->flush();

            return $this->redirectToRoute('app_versionemiss_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->render('versionemiss/new.html.twig', [
            'version_emiss' => $versionEmiss,
            'form' => $form,
        ]);
    }

    #[Route('/{id}', name: 'app_versionemiss_show', methods: ['GET'])]
    public function show(VersionEmiss $versionEmiss): Response
    {
        return $this->render('versionemiss/show.html.twig', [
            'version_emiss' => $versionEmiss,
        ]);
    }

    #[Route('/{id}/edit', name: 'app_versionemiss_edit', methods: ['GET', 'POST'])]
    public function edit(Request $request, VersionEmiss $versionEmiss, EntityManagerInterface $entityManager): Response
    {
        $form = $this->createForm(VersionEmissType::class, $versionEmiss);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->flush();

            return $this->redirectToRoute('app_versionemiss_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->render('versionemiss/edit.html.twig', [
            'version_emiss' => $versionEmiss,
            'form' => $form,
        ]);
    }

    #[Route('/{id}', name: 'app_versionemiss_delete', methods: ['POST'])]
    public function delete(Request $request, VersionEmiss $versionEmiss, EntityManagerInterface $entityManager): Response
    {
        if ($this->isCsrfTokenValid('delete'.$versionEmiss->getId(), $request->getPayload()->getString('_token'))) {
            $entityManager->remove($versionEmiss);
            $entityManager->flush();
        }

        return $this->redirectToRoute('app_versionemiss_index', [], Response::HTTP_SEE_OTHER);
    }
}
