Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916617;
	b=e1bkdgw3cOv009/xOyFdSD8NrznS/Xp0caCD14Hqpm3crHf14R9T414cNpS5c3GXXpEu
	 yYyXG4Y6tXfZybETQz3dhvZJmVzrRvpNTl3yyL3IPa0YMrT+jds20dMPx9WfbvVXJPQsd
	 czQvi1fF5wOKIC2F6RkgxPFupqUvRsfHAsWqRbI8trVJ7q8Gd3DYRBcLSfOu395MKG9CH
	 FNMJVfu9UDa2auoP1HCsCNJ3N29P68KuwfOFEbC73ogrwM7/Wv9uqNJsdMRdTE03pe+NW
	 T4vfPgMDrhDEXSykrgB8SRMahDUM7b6/my0kPxSlkxR2BpVkjW1Cc9OxsC8nDebR53Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916617;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wtwea7ph9Gt4cMjEAmsVWKHHJWEsrIOWSiF2hCwRIsE=;
	b=4oWqiuvfqnnN7f1M/oPAZRoIWXLKAEqR9nebfQgLhe7M32iQLgIuf1IDBk2M9sDUEAEK
	 ajiBZLkuqtSXDKxwnIOcMX80a+xbH0pTcNvftd/xQ3oFPyK8jGvvcaFZ5KYhufIQErdHn
	 OIpJq8R7WTziHL8oSdWp3ShOX/rUtz3egKu0/4RpTZdUyeH5DMEwHegyjyUkvRPegISdV
	 jkGJxHHHXUj2g/HRPmsr37NO/a+1nsAj15CFz3BAaRR2SD5JHxJNpZABEzeUwLl1aSOFG
	 C4VvPVvX3BUt5afZTWJ9pGNA2RM7LfLi4Rj/yIjYczM9uJ+/2CuBya/RBiyB+KrhUzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ge7LqB6P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BEF3606A329
	for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 15:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ge7LqB6P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5ADD1F00936;
	Thu, 10 Dec 2026 15:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916617;
	bh=wtwea7ph9Gt4cMjEAmsVWKHHJWEsrIOWSiF2hCwRIsE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ge7LqB6Ph3+UccfWf1N4ksVovc39v431UMJ06dELNtveQHqYUkquPqX4bPA/7FVdx
	 Tf/EwLGZO6NoSOtWzcJZ4tXAYdakSF6qlABxpIxUWoERG1VZP76QwZyJx2aaz4/aYa
	 Umyn25yEgDOexV8qAIx9x8pnUwe7pByuoZ29/TRsU32cYIOcBevXJYLEoJbSkdBwJE
	 TEiMXWQpZvl/vcwnBEtEObB7xMJeT/Wc/EK0aAjACj7V3MHFJ72An8UMueQdCkBFIh
	 vR4qjUI6iq8eJNTVUUOlN0DB8hRfizSPlt5fi6Ga8pIvw2bwwr4zkciU1GsSt8gYgJ
	 vm2ahqwO+TXrw==
Message-ID: <sashiko-outbox-261447@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dm zoned: Fix potential NULL dereference in superblock
 error logging
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>, agk@redhat.com
Cc: snitzer@kernel.org, mpatocka@redhat.com, bmarzins@redhat.com, damien.lemoal@wdc.com, hare@suse.de, dm-devel@lists.linux.dev, bob.liu@oracle.com
In-Reply-To: <20261210151725.429166-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210151725.429166-1-liguangshuo@mail.sdu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:30:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dm zoned: dmz_zmd_err() logs empty prefix on secondary
  superblock failure
--

commit efb4b7a76dc5d1b05d82bbc8376ce38252c1b8c8
Author: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

dm zoned: Fix potential NULL dereference in superblock error logging

This commit replaces dmz_dev_err() with dmz_zmd_err() when logging a
secondary superblock read failure in dmz_load_sb(), avoiding a NULL
pointer dereference after dmz_lookup_secondary_sb() clears zmd->sb[1].dev.

> diff --git a/drivers/md/dm-zoned-metadata.c b/drivers/md/dm-zoned-metadat=
a.c
> index 094b632158825..0b29acad2020a 100644
> --- a/drivers/md/dm-zoned-metadata.c
> +++ b/drivers/md/dm-zoned-metadata.c
> @@ -1256,7 +1256,7 @@ static int dmz_load_sb(struct dmz_metadata *zmd)
>  		ret =3D dmz_lookup_secondary_sb(zmd);
> =20
>  	if (ret) {
> -		dmz_dev_err(zmd->sb[1].dev, "Read secondary super block failed");
> +		dmz_zmd_err(zmd, "Read secondary super block failed");
>  		return ret;
>  	}

[Severity: Low]
Does dmz_zmd_err() log an empty "()" prefix here?

dmz_zmd_err() formats the prefix from zmd->label, which is only set in
dmz_check_sb() for metadata v2 after primary superblock checks pass.  On
metadata v1, zmd->label stays empty, so a secondary superblock read
failure regresses from logging the device name to printing "()".

Since the secondary superblock always resides on zmd->sb[0].dev and that
pointer is already set earlier in dmz_load_sb(), using
dmz_dev_err(zmd->sb[0].dev, ...) avoids the NULL pointer dereference while
still identifying the device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210151725.4291=
66-1-liguangshuo@mail.sdu.edu.cn?part=3D1
