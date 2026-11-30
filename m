Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023413;
	b=ZxHwNzO+ULYu6yTgsXulyvQ/sEaEOJsGISZ8sHAcB0l7gpleijzig95p5LIgvj3W8YKh
	 tWJlqVmwMEfElLRf9C2aFIHKAIVbAFYojM0Ep6Vmq2TZUeonnFwkzxZ4XcbN2C7MY15cF
	 aWTukZOpcJzGxLau6lOG/9Rs8KuccU6ielagCCEJNudplXNCFskFTe/i2XRYVURQ1Ajt3
	 Us0oYc2i5uPxz2FwX8c62u1+z1YGfuv2IZ7V7zTF4jxt5Mz4VZYJrc+6NXGFmiPt7WO+t
	 ugwWbVc6mQsS4AA180tMdYKk0zJPv/K1W/6LEMa8TYNb2z+nLXk/hr96a9mmYjxyRkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023413;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=pArk1QvrlJPlhH3JlHcdlTf1+diC9MBl9kwnN3Ml6Ns=;
	b=CHzrunKmvzOVVX1rgYcjcTYdnjG/POIwjinQw1KgcCx0zg8+dYtUiTBvQhlanLN9PJF1
	 ONbh/hA9XU17m6lC+KkEvRFMIQKxzCFPtWDIjM6Ytp34bAnZV4wLpAN8e+WL2jMhC67cw
	 8EEVpxLQbvmem9KQtkbI6EJoQqGVvJfNAuJmA4srwXEhnSE5EyGRRFveVAvYVmw+F6gMB
	 cNmtB125SqRYlqDqxJhx/TH2iCNYjJeLcZ6/4YlU++R7lBXKZy0p1J2sqI4zE7YRs5UyS
	 NPIqZ+dMaYUUCTgdrzSDWDsLYV8rp8P/AYPw6ZH8F2FDMTKt8RLPdmKIvhJIW/TKTlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OIwZ94c7;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A60606A31C
	for <dm-devel@lists.linux.dev>; Mon, 30 Nov 2026 07:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6A60606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OIwZ94c7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796023411;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pArk1QvrlJPlhH3JlHcdlTf1+diC9MBl9kwnN3Ml6Ns=;
	b=OIwZ94c7ZqJ1YUgqspg+sQL/RBsyddvExG8ZR0Sma0XABHrdXqpDyV+njyEQvcU76ZB7MC
	EAgu+v8wyPBatKSnaD0FX+6L8r8nwsWjlOh5fNZqxYhqkeH/yGItshY/U8VauAXRFckqEN
	/kW4keyJof1K3uW5IbVx8zHNRCpydXg=
X-MC-Rep: binary re single
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com
 [209.85.208.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-169-K_fhbut_PlW-hKiacPDM1Q-1; Mon, 30 Nov 2026 07:23:25 +0000
X-MC-Unique: K_fhbut_PlW-hKiacPDM1Q-1
X-Mimecast-MFC-AGG-ID: K_fhbut_PlW-hKiacPDM1Q_1796023404
Received: by mail-lj1-f199.google.com with SMTP id 38308e7fff4ca-3adfcaea19aso45891541fa.1
        for <dm-devel@lists.linux.dev>; Sun, 29 Nov 2026 23:23:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796023403; x=1796628203;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pArk1QvrlJPlhH3JlHcdlTf1+diC9MBl9kwnN3Ml6Ns=;
        b=d017YaxfScdHjSu/kQRBaE9cx6RNW51M9opl5E3ye01cPSgmt34Vu7Lmh1GR119AcF
         Wbs0/NgisxNVjPK0/EIK1mbCF61C0tYyIXVsm7tOhROsFibisQYY48S51yQaFam6E/A+
         vjVSLZUn+1M7c8kCURbM41ja3NeQxOaQ2Q1DjbA3YdeMzwjGlqNxSfc56KSVRrVTY/HL
         SWmx0l5muHIQxyveArbCOD86iW3hMBuGD2UaPrjwVp9Fxr3+y7bul1iiKHn65I2w/QCM
         qrLYBZxMtfQ//MkxKdg21Ws22gZC3wPIxY7w6wqzMiU6jbV25b98u/ae8DfVDcMKDSRO
         4TXw==
X-Forwarded-Encrypted: i=1; AL+hErH1WGfzF2mFomJPtSw12VKDrTP1PkBl+Q6/INiKA36c1iXUmym5lcO6aLCCNcmy4bctWVw8l+YqBA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8xKrRHFUE958fed4Z5wjaE881jNLlguklADRlGScqXCE820cw1
	WPdAnie2l83dxPQvuSsaz2km/kZec0E5HLgLgqcItGnGRoIAepdn4H/Xcn1PAc+rjCXMqjJt8F+
	4BrwsOOVF6dSbz64Ds38LzfphCfb1A+uXdpe2+xZ5k9xM041uWT6VKHg3FMYFz739FmsAaDbH+F
	qwhxbvzSfwYwP/9jYN6aW6J+2qXpxZm9HMhg==
X-Gm-Gg: AZFdTZe6b5e97u3U4Beo8GlSh4do/7bLhuosdMMjL4ZQZ/LbDGiCOZg7SFgUu5VyUKg
	FIHA7LNHUxX+tXtg2nWq9qq+c4oiiIoWVXRghL086ZpQt83rZjDWM6m7ImhVVe1/aKY7fo+QcY9
	qCybhRmmm9k/gU1WpbTo5b7rHN/yOW8vdvrfbG8k2msAXsikWhpJ+aozITDtv+wL3z3x83RAanE
	vcj9HhUwIASf3uLZh22LFnsiIJqFmUdKf3MtxUkyMkCo29XWiM=
X-Received: by 2002:a05:651c:2214:b0:3ab:41c8:fc15 with SMTP id 38308e7fff4ca-3ae7f9d964fmr91770971fa.12.1796023403549;
        Sun, 29 Nov 2026 23:23:23 -0800 (PST)
X-Received: by 2002:a05:651c:2214:b0:3ab:41c8:fc15 with SMTP id
 38308e7fff4ca-3ae7f9d964fmr91770921fa.12.1796023403201; Sun, 29 Nov 2026
 23:23:23 -0800 (PST)
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <66133e69-7c3f-74bf-32b0-fdc9f0fd836c@redhat.com>
In-Reply-To: <66133e69-7c3f-74bf-32b0-fdc9f0fd836c@redhat.com>
From: Ming Hung Tsai <mtsai@redhat.com>
Date: Mon, 30 Nov 2026 15:23:11 +0800
X-Gm-Features: Aa3M54q54Am7x6x3DFsHaVulkRt5eccIcEXSooy8FTv0U0h-cIpfTR0kN5BZqu4
Message-ID: <CALjSBEvos1TmfmA88bnzx-AuJNgjQe2qCKB3fgBEd_haVPN5vg@mail.gmail.com>
Subject: Re: [PATCH] dm persistent data: assign new_root only when removal succeeds
To: Mikulas Patocka <mpatocka@redhat.com>
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
	Benjamin Marzinski <bmarzins@redhat.com>, dm-devel@lists.linux.dev
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 0_lianDmPlei8jAMQOSwEvhKFHEkbvJCBwgm-CayysE_1796023404
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 4:56=E2=80=AFAM Mikulas Patocka <mpatocka@redhat.co=
m> wrote:
>
> The commit b6e58b5466b2 ("dm btree remove: assign new_root only when
> removal succeeds") fixed a crash when removal failed due to I/O error.
> This commit overlooked a similar problem in remove_one. This problem is
> latent because it is only reachable from __remove_range ignores new_root
> on error, but it still wrong to read uninitialized memory.
>
> Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
> Assisted-by: Claude:claude-opus-5
>
> ---
>  drivers/md/persistent-data/dm-btree-remove.c |    3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> Index: linux-2.6/drivers/md/persistent-data/dm-btree-remove.c
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- linux-2.6.orig/drivers/md/persistent-data/dm-btree-remove.c
> +++ linux-2.6/drivers/md/persistent-data/dm-btree-remove.c
> @@ -755,7 +755,8 @@ static int remove_one(struct dm_btree_in
>                 r =3D -ENODATA;
>
>  out:
> -       *new_root =3D shadow_root(&spine);
> +       if (!r)
> +               *new_root =3D shadow_root(&spine);
>         exit_shadow_spine(&spine);
>
>         return r;
>

Unlike dm_btree_remove(), which removes an existing thin device entry,
remove_one() discards a single data mapping from the given key range,
so -ENODATA is acceptable here. I'd take Sashiko's suggestion as a
best-effort fix for now and address other -ENODATA corner cases later,
as they are hard to reach.

    if (!r || r =3D=3D -ENODATA)
        *new_root =3D shadow_root(&spine);


Hank
