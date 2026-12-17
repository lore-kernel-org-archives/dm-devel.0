Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485489;
	b=OEPViNF43qK3yBM2SzcXtsSdE2wleIGu0EN6wYMc47ZxnMYnVD+eAq6SiidH93xGQB29
	 RI772xdCEULeGGf///Nko5o4gvJUUcxQiuoWNRUvfHAgyNxRfgEYb5fioYPVBrFWvl4sW
	 F38Js1Y+mPFOL4LHxV06xXm6rXAs2Ayf09gfvE09m75uEGUQnSsJKVs9wUeog1ilcFD9y
	 5jH1wM6yX9jqtTqJREe1+ROUPAcX6RGM8+XuFEaPwGyvSrZG6gNYdIk3rKMLkfT4oByGn
	 2bT9UC8EX70XvHmDueZbK2jFvH4KW0+NzS98wA5uOmYWLzuNUrN74Ol4OPBUsTAnykQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485489;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cLOh8INP5zySJjCGIzJBqMLehRtWrhCeGKUjEMJBmo8=;
	b=XXpidkiwXI4WO5lqhxPzTIXzc7DvCJCzGSpcCzraNm2fK282M5fTixurBFtGn0XsSOsY
	 WRLCx5gxWq3BcAtquej6X7guGPgRlY+Irf9SgASfSdo85/xSOKWnedPl0m7dfYNLjhCnC
	 /9nhF7vM5z0Lt+cqKpyLeOihtNmAXYyEP+fHJuWiMKmLnm3X6GoYbba2NgY3kdufKG8TX
	 v9xfk8ccYlRx3U/2nT428k3ULzSbUcytL7ortSm32vi+qUFDhvtxBK8HynXuMVVowMzL/
	 qoExINuQFARDrjLa6A2usFw8O/yEDhghjZEiGHbl5SUUkSd8H7xtpJ/XnDLehKiPzuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFZweQqo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2E4606A31D
	for <dm-devel@lists.linux.dev>; Thu, 17 Dec 2026 05:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFZweQqo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E74FC1F00936;
	Thu, 17 Dec 2026 05:31:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797485489;
	bh=cLOh8INP5zySJjCGIzJBqMLehRtWrhCeGKUjEMJBmo8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EFZweQqolZ8QwEF1cn6WHczoWPvpvC6SFveIq1Irnk4vv0Y1i8hN/i4x/XtPt7Jrz
	 oamaUigYzBVQUcflYJAZdCpGbgKilbVvRPm73Km/hYQxynlEpnFBcSg1LG1ruBRmYA
	 H00GfXvSwIBs/V5hXNtA0CWU+eHVE+nFbakf9wSKXKzU3aBl4CWQPy3unotxXU5svr
	 TDvqDd0zq5weqmbQUgGSBrDd2dRwOj5QnAEGAbhf5/jWhPNCoRSqjkp6LS70LPGxzL
	 +WRF7ASaTV8tcF4HSQ+jRD7aPRl3+9zPLbl1U7MyHQlDHtjOW5xcp8nZLoTOH/QAth
	 /N3y6miEElujQ==
Message-ID: <sashiko-outbox-274510@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dm-integrity: validate recalc_sector alignment
 in superblock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>, "Alasdair Kergon" <agk@redhat.com>, "Mike
 Snitzer" <snitzer@kernel.org>, "Mikulas Patocka" <mpatocka@redhat.com>, "Benjamin
 Marzinski" <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev
In-Reply-To: <20261217051439.478-2-luob87709@gmail.com>
References: <20261217051439.478-1-luob87709@gmail.com>
 <20261217051439.478-2-luob87709@gmail.com>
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
Date: Thu, 17 Dec 2026 05:31:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dm-integrity: recalc_sector check rejects reset_recalculate
  and recalculate
- [Medium] dm-integrity: recalc_sector alignment check breaks recovery
  mode
--

commit 9f33ea5622536220229b4d2d595bbe2bb5980df8
Author: Bin Luo <luob87709@gmail.com>

dm-integrity: validate recalc_sector alignment in superblock

This commit adds alignment checks for sb->recalc_sector against
ic->sectors_per_block in dm_integrity_ctr() and dm_integrity_resume() to
avoid BUG() crashes when recalculation or bitmap operations run on a
corrupted superblock.

> diff --git a/drivers/md/dm-integrity.c b/drivers/md/dm-integrity.c
> index 6968e38888db9..c6f2d4207b2c0 100644
> --- a/drivers/md/dm-integrity.c
> +++ b/drivers/md/dm-integrity.c
> @@ -3941,6 +3941,14 @@ static void dm_integrity_resume(struct dm_target *=
ti)
>  		goto skip_writes;
>  	}
> =20
> +	if (unlikely(((ic->sb->flags | flags) & cpu_to_le32(SB_FLAG_RECALCULATI=
NG)) &&
> +		     (le64_to_cpu(ic->sb->recalc_sector) & (ic->sectors_per_block - 1)=
))) {
> +		memcpy(ic->sb, ic->sb_copy, sizeof(struct superblock));
> +		DMERR("Corrupted superblock, recalc_sector is not aligned to block_siz=
e");
> +		dm_integrity_io_error(ic, "superblock check", -EINVAL);
> +		goto skip_writes;
> +	}
> +
>  	if (ic->mode =3D=3D 'R')
>  		goto skip_writes;

[Severity: Medium]
Does checking recalc_sector alignment before the ic->mode =3D=3D 'R' return
break recovery mode when the low bits of recalc_sector are corrupted?

Recovery mode is intended for salvaging data from damaged superblocks
(sync_rw_sb() skips the superblock MAC check when ic->mode =3D=3D 'R') and
never runs recalculation or bitmap operations, so an unaligned
recalc_sector cannot trigger the BUG() crashes there.

Skipping the check when ic->mode =3D=3D 'R' in both dm_integrity_resume() a=
nd
dm_integrity_ctr() would avoid that regression.

> @@ -5390,6 +5398,13 @@ static int dm_integrity_ctr(struct dm_target *ti, =
unsigned int argc, char **argv
>  	DEBUG_print("	log2_buffer_sectors %u\n", ic->log2_buffer_sectors);
>  	DEBUG_print("	bits_in_journal %llu\n", bits_in_journal);
> =20
> +	if (((ic->sb->flags & cpu_to_le32(SB_FLAG_RECALCULATING)) || ic->recalc=
ulate_flag) &&
> +	    (le64_to_cpu(ic->sb->recalc_sector) & (ic->sectors_per_block - 1)))=
 {
> +		ti->error =3D "Corrupted superblock, recalc_sector is not aligned to b=
lock_size";
> +		r =3D -EINVAL;
> +		goto bad;
> +	}
> +
>  	if (ic->recalculate_flag && !(ic->sb->flags & cpu_to_le32(SB_FLAG_RECAL=
CULATING))) {
>  		ic->sb->flags |=3D cpu_to_le32(SB_FLAG_RECALCULATING);
>  		ic->sb->recalc_sector =3D cpu_to_le64(0);

[Severity: Medium]
Can checking ic->recalculate_flag here regress reset_recalculate and
reject enabling recalculate on volumes with an inactive recalc_sector?

Both recalculate and reset_recalculate set ic->recalculate_flag.
Previously, reset_recalculate succeeded on a corrupted recalc_sector
because dm_integrity_resume() resets it to 0 before use; now both
dm_integrity_ctr() and dm_integrity_resume() fail it with -EINVAL.

When SB_FLAG_RECALCULATING is clear on disk, recalc_sector is inactive
(and did not exist in SB_VERSION_1).  It only reached dm_integrity_resume()
unaligned because resume reloads the superblock and merges saved
SB_FLAG_RECALCULATING into ic->sb->flags without zeroing recalc_sector.

Skipping the check when ic->reset_recalculate_flag is set and zeroing
ic->sb->recalc_sector in dm_integrity_resume() when merging
SB_FLAG_RECALCULATING from flags onto a superblock that lacked it would
fix the underlying issue without breaking either option.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217051439.478-=
1-luob87709@gmail.com?part=3D1
