Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032347;
	b=oDXy/tLYBTPlIR9VPU1DEAnZgiO0ifzg4CwuPKAajusHEFODY3V9jdQ/+ArgCkcPcZUj
	 JwnX5D6Mxr1REfRqGhwgu+FnYZwMrd3cwqEZ67uMdkbPo8sPv3y2N4bi6XaI9p9j1BPFT
	 ACET24bcMLDbpBBOG+/3pQvnRvtVmSP65y4ESBetHS+UxO2wejkpOh5DrGcrw0/P5K8u4
	 ZTEWdN81gKwPsE4OrNdnUNScKdPSEtz7hyGFFWkEoV0GNQQlZHVVU9nY2U5+8Se3fpgRa
	 n83KW32u/Ol16Mgr6yCfHxBc/2Z5br32RyM61E3wc0oaTIOiNWU2XWgag7v4S69zNGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032347;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=PaS2C4gWSRF1NZkvLGFtCy8MlFWsC8Vcq2a93T/BRp4=;
	b=o7vqwUypD9HVmGJzK4GDBnd0y0Qduwwuk/ru7eKS+mCYrV9i6eLuqizyKhTclhZ45hcq
	 Ws5vKl5lz4pMBnP1CWRG50fFqZ2oxxePadSDJ0XZ5L6deIB1bxRN1yhReta+jybD90pr/
	 xnMJ8eJh0p/jBcBp4nCSJx9qj3pqHtHH3iB+40qpARu5rp/4lPaoJ5DGUSbVoP+4HZ1kJ
	 zVBbV8y/q+sXOQPDqUgtrtHkjLentW3fsfo6tR488qYz0t89h9+r7kSm5pujP45Fo8XiX
	 aZn2hE+tVaAi7321b+NQosaDiskBf1Kha6uA80gB583PwcShrPBfEl8L0p/AiYxQC3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H9dh51By;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF17A606A325
	for <dm-devel@lists.linux.dev>; Mon, 30 Nov 2026 09:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF17A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H9dh51By
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796032345;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PaS2C4gWSRF1NZkvLGFtCy8MlFWsC8Vcq2a93T/BRp4=;
	b=H9dh51ByORb1iHyJ5ymp3dEgMxtpJtGUCX4rMN3FF6lsAMf32HbPyQCxRZri7k3b6ogeoI
	opbJdxJU7DYDqMJWZPxO1ggp6lb2nCQVn9O10z4+z2LFtISo5DP/ppR+KQnSAF177DTf1Y
	voQ+vkocFWgI4hSdSCTs/qbft+dCFN4=
X-MC-Rep: binary re single
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-304-JC6Sjqm8PJO6QPsXxTiMdQ-1; Mon, 30 Nov 2026 09:52:23 +0000
X-MC-Unique: JC6Sjqm8PJO6QPsXxTiMdQ-1
X-Mimecast-MFC-AGG-ID: JC6Sjqm8PJO6QPsXxTiMdQ_1796032342
Received: by mail-lj1-f197.google.com with SMTP id 38308e7fff4ca-3adf57a6f70so41372081fa.3
        for <dm-devel@lists.linux.dev>; Mon, 30 Nov 2026 01:52:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032342; x=1796637142;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PaS2C4gWSRF1NZkvLGFtCy8MlFWsC8Vcq2a93T/BRp4=;
        b=ENggC+O0OKjwvkdyG0GvEmFHtJLF7Bv8zIsfJ1AKGYtxFSSJCAqZkPZ9nD9yiZcvHD
         d1bajzoJiUkwF0IOxUOC+dXgvYal8EsOk11unQMvfRWeR0PHqFdPKQ32d2OG5gHfJLW+
         4+8Rwayn0nSB8te7DXLCSWYtWyDJfcjQZ7UUjCNc6gaJ5mSX836xIJGLGrJeyWHm4fEF
         HQmZz3gNP3juo3WHvTQDCfoSFMn4t8uK5AyYoVByzZad6PMQ9bik0FB6BBwmhyAIIidu
         u/xe+JqONPIRrv7+BrooNDyHSmoKnNHgyBTnzciO5Lqm88WZHjM/8csfZN5kHWnt7lSG
         YMKw==
X-Forwarded-Encrypted: i=1; AL+hErEQDlzel0e4o+igfYZUIw4euquUedcNISDQyDa6+Hn/HchnaEBNEEG+V3VRxDboLtEnoFbBYtf6pg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8Pog2lO0BsRU2rXIqm1JOKejD94vA4KQ2St5O9pXhGk41SlUeE
	+kkzazJUJJUTOUspiXr8QOp6QjAkasOIlph8y69fKhvJc3thFOjnvvtzeDsKmEdTCcd7FrVrSiE
	97x8Ls2uuqegrO5w18Xuo86NxjadBPq1NPh+JB5Nc/YvS/HEOYN7ajRW3k+geIxIuew68EExQCD
	YU4bUIS1335O0TpLQP1cUBTffBaSGDttXiOw==
X-Gm-Gg: AZFdTZcsbvuVeQPEzHjzeDWc1c3l+ncumyVvFrxYB4qtJD+IFiUeS0W2h/aUL7/S7Dc
	5CDbKPITaVf56GMmg8vVUaGyTLPaiwiecAV6Ko25qXh7z6KZ+fE8D/zJxz/lPnmjIVDb3gWbV4v
	+n8O2UaMJfRQ0PgYHUtOOMNpcQCghJSh//vckZV2Qhbdx6ALZIjbF57IU+dsxaRG/ELGKVjxFiG
	IySM0akBzXDNLB5OvWBQzN7wajMvpDtaqLXlO0kioY1WRABKA0=
X-Received: by 2002:a05:6512:1052:b0:5c1:5703:8b36 with SMTP id 2adb3069b0e04-5c1bc7168a8mr9457167e87.9.1796032341993;
        Mon, 30 Nov 2026 01:52:21 -0800 (PST)
X-Received: by 2002:a05:6512:1052:b0:5c1:5703:8b36 with SMTP id
 2adb3069b0e04-5c1bc7168a8mr9457158e87.9.1796032341581; Mon, 30 Nov 2026
 01:52:21 -0800 (PST)
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <80363388-6be5-c75c-652c-8b99096c5cd1@redhat.com>
In-Reply-To: <80363388-6be5-c75c-652c-8b99096c5cd1@redhat.com>
From: Ming Hung Tsai <mtsai@redhat.com>
Date: Mon, 30 Nov 2026 17:52:10 +0800
X-Gm-Features: Aa3M54pPHNjjxVkQgMuBXSvnmiNngN1dMJSBC7kFCIVnY1HVeqJat6h32e961OA
Message-ID: <CALjSBEt40iPPsG87gPCoNgnDbqBP1wG9Z5ZhswptA28Ozey4Ng@mail.gmail.com>
Subject: Re: [PATCH] dm-cache: delete unused dm_cache_metadata_set_read_write
To: Mikulas Patocka <mpatocka@redhat.com>
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
	Benjamin Marzinski <bmarzins@redhat.com>, dm-devel@lists.linux.dev
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: XuSQ8qNaOGlb_w4AVqly5We0B2FTRfxg_RVCKlpz-FI_1796032342
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 4:54=E2=80=AFAM Mikulas Patocka <mpatocka@redhat.co=
m> wrote:
>
> dm_cache_metadata_set_read_write can't change the state from read-only to
> read-write - the macro WRITE_LOCK_VOID returns if the device is
> read-only, thus dm_bm_set_read_write is not executed.
>
> Luckily, this doesn't cause any user-visible bug because the change from
> read-only to read-write is never requested. So, we can just delete the
> non-working code.
>
> Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
> Assisted-by: Claude:claude-opus-5
>
> ---
>  drivers/md/dm-cache-metadata.c |    7 -------
>  drivers/md/dm-cache-metadata.h |    1 -
>  drivers/md/dm-cache-target.c   |    1 -
>  3 files changed, 9 deletions(-)
>
> Index: linux-2.6/drivers/md/dm-cache-metadata.c
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- linux-2.6.orig/drivers/md/dm-cache-metadata.c
> +++ linux-2.6/drivers/md/dm-cache-metadata.c
> @@ -1729,13 +1729,6 @@ void dm_cache_metadata_set_read_only(str
>         WRITE_UNLOCK(cmd);
>  }
>
> -void dm_cache_metadata_set_read_write(struct dm_cache_metadata *cmd)
> -{
> -       WRITE_LOCK_VOID(cmd);
> -       dm_bm_set_read_write(cmd->bm);
> -       WRITE_UNLOCK(cmd);
> -}
> -
>  int dm_cache_metadata_set_needs_check(struct dm_cache_metadata *cmd)
>  {
>         int r;
> Index: linux-2.6/drivers/md/dm-cache-metadata.h
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- linux-2.6.orig/drivers/md/dm-cache-metadata.h
> +++ linux-2.6/drivers/md/dm-cache-metadata.h
> @@ -138,7 +138,6 @@ int dm_cache_write_hints(struct dm_cache
>  int dm_cache_metadata_needs_check(struct dm_cache_metadata *cmd, bool *r=
esult);
>  int dm_cache_metadata_set_needs_check(struct dm_cache_metadata *cmd);
>  void dm_cache_metadata_set_read_only(struct dm_cache_metadata *cmd);
> -void dm_cache_metadata_set_read_write(struct dm_cache_metadata *cmd);
>  int dm_cache_metadata_abort(struct dm_cache_metadata *cmd);
>
>  /*
> Index: linux-2.6/drivers/md/dm-cache-target.c
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- linux-2.6.orig/drivers/md/dm-cache-target.c
> +++ linux-2.6/drivers/md/dm-cache-target.c
> @@ -904,7 +904,6 @@ static void set_cache_mode(struct cache
>                 break;
>
>         case CM_WRITE:
> -               dm_cache_metadata_set_read_write(cache->cmd);
>                 break;
>         }
>
>

I plan to make it work properly in the read-only mode series, which is
currently in planning, so keeping it avoids re-adding it later. If
you'd prefer not to carry a no-op call in the meantime, I'm happy to
drop it here and re-introduce the updated logic with that series.


Hank
