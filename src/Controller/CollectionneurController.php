<?php

namespace App\Controller;

use App\Entity\Collectionneur;
use App\Form\CollectionneurType;
use App\Repository\CollectionneurRepository;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

#[Route('/collectionneur')]
final class CollectionneurController extends AbstractController
{
    #[Route(name: 'app_collectionneur_index', methods: ['GET'])]
    public function index(CollectionneurRepository $collectionneurRepository): Response
    {
        return $this->render('collectionneur/index.html.twig', [
            'collectionneurs' => $collectionneurRepository->findAll(),
        ]);
    }

    #[Route('/new', name: 'app_collectionneur_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $entityManager): Response
    {
        $collectionneur = new Collectionneur();
        $form = $this->createForm(CollectionneurType::class, $collectionneur);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->persist($collectionneur);
            $entityManager->flush();

            return $this->redirectToRoute('app_collectionneur_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->render('collectionneur/new.html.twig', [
            'collectionneur' => $collectionneur,
            'form' => $form,
        ]);
    }

    #[Route('/{id}', name: 'app_collectionneur_show', methods: ['GET'])]
    public function show(Collectionneur $collectionneur): Response
    {
        return $this->render('collectionneur/show.html.twig', [
            'collectionneur' => $collectionneur,
        ]);
    }

    #[Route('/{id}/edit', name: 'app_collectionneur_edit', methods: ['GET', 'POST'])]
    public function edit(Request $request, Collectionneur $collectionneur, EntityManagerInterface $entityManager): Response
    {
        $form = $this->createForm(CollectionneurType::class, $collectionneur);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->flush();

            return $this->redirectToRoute('app_collectionneur_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->render('collectionneur/edit.html.twig', [
            'collectionneur' => $collectionneur,
            'form' => $form,
        ]);
    }

    #[Route('/{id}', name: 'app_collectionneur_delete', methods: ['POST'])]
    public function delete(Request $request, Collectionneur $collectionneur, EntityManagerInterface $entityManager): Response
    {
        if ($this->isCsrfTokenValid('delete'.$collectionneur->getId(), $request->getPayload()->getString('_token'))) {
            $entityManager->remove($collectionneur);
            $entityManager->flush();
        }

        return $this->redirectToRoute('app_collectionneur_index', [], Response::HTTP_SEE_OTHER);
    }
}
