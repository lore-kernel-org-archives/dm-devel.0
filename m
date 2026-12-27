Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798388357;
	b=x44ML5tcDEa+qZ5C1jFd6+s3yadNct/Qu8UV+tPozbtAl0o41szXjFHZGAcEeY+paj/e
	 4z4z50fD9mBI9Le9SPMMP3LE1MAn3TgX5jFkWfct5STi/eUwsy98/0TdXanzZizjaNYkg
	 IungTaAvS/VsMx1csSkVAzgMjmI+OUlXkcjQEcPdbAc+nDfCFkKi3ESm7fumFYMGYMQd4
	 0hW8ThjnTLoIPP926yiTAaFm+kDh7UoQPuAayU34WugG1vTPXv33Wsbo1RvoK3YEODzII
	 atrAhlk4421x9qG3z8q+/VAicHoT0uy5fhbUyp2ZlReMHnNhnAH8QaAj2YYKY52UhlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q5Spul5tTgM3oWfw5+5k8CgHb2Tomuh0/D0TrIlEr1s=;
	b=ZxRdq4XyH/cmO0GBg3jWaRRL89t170VanvAivfhTDipcr3kxc21/dncLsY6gw3GLLfN+
	 O9UuPJhgTrdw1CsdlQmoqw5asrEbkT/0UpcFmEN58izjDExxnmN4tl4PWS38auGEz6l1r
	 NT8u9RbPwUuqPUXQWXI2Pj3itfpaHTkZYUQtzLgrV6QldWMZ3CfUV12v7yBJ2d2ph+CL3
	 Cr+b79XhSdORzUasc04a4kIwbo+0LaGsv9YDPC40lPFt0Uv7yMwrDTg8deLSqSyM+x60H
	 zvmxQOH/Kkv8VdNxbmPGcWO5IhI58PEleShpWKoJhlHeye8L2JEUbTcVzOSBo0IXC/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBzAdtc2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2215B606A31A
	for <dm-devel@lists.linux.dev>; Sun, 27 Dec 2026 16:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBzAdtc2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9588C1F000D9;
	Sun, 27 Dec 2026 16:19:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798388357;
	bh=q5Spul5tTgM3oWfw5+5k8CgHb2Tomuh0/D0TrIlEr1s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iBzAdtc2IuhYaYyyQV1/sDc+xYP9a/9RsAFdXljQDqJ+ZttC961cE3yr519mTJaXw
	 YLRK3XEiDxFcoergfXORvquOA4QLyA/ldaYCO192YKxZVyn2fFIYOXdWiwyFbonbUy
	 fhpjOfLI3QzUSK7mnu7xac8MgVCURLBKA/8NIs66tGVpmeg3zqA2vEGiitL+0lzICt
	 CKX1ARztpsxvbE4cX0JqexJZnnSTwsZ9loBFf0CjbCJ4phuOzJSPkh1sV0QTOHbu8Q
	 qzB4pAxKeIwHg9i8WRvDK6rVSuKFONXTiNrpAvBEla+MPK4MJEA6W4pUQXfkqJyvp/
	 j8H7h+wUQmX/g==
Message-ID: <sashiko-outbox-289664@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dm array: don't BUG() on a wrong nr_entries when
 resizing
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?WWFvcWkgR3VvIChOVFUgU2luZ2Fwb3JlKQ==?= <ianwalls0903@gmail.com>, mpatocka@redhat.com, bmarzins@redhat.com, snitzer@kernel.org, agk@redhat.com
Cc: dm-devel@lists.linux.dev, mtsai@redhat.com, hexlabsecurity@proton.me
In-Reply-To: <20261227160311.79912-1-ianwalls0903@gmail.com>
References: <20261227160311.79912-1-ianwalls0903@gmail.com>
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
Date: Sun, 27 Dec 2026 16:19:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dm array: resize mutates root and refcounts before nr_entries
  check fails
--

commit 687781824a3f18bd9fc96082d1d9301b80d71d5d
Author: Yaoqi Guo (NTU Singapore) <ianwalls0903@gmail.com>

dm array: don't BUG() on a wrong nr_entries when resizing

This commit checks ab->nr_entries against the target entry count in
shrink() and grow_extend_tail_block(), returning -EILSEQ instead of
hitting BUG_ON() in trim_ablock() and fill_ablock().

> diff --git a/drivers/md/persistent-data/dm-array.c b/drivers/md/persisten=
t-data/dm-array.c
> index f1afbb89bce6c..2efa051bf0930 100644
> --- a/drivers/md/persistent-data/dm-array.c
> +++ b/drivers/md/persistent-data/dm-array.c
> @@ -528,6 +528,14 @@ static int shrink(struct resize *resize)
>  		if (r)
>  			return r;
> =20
> +		if (le32_to_cpu(ab->nr_entries) < resize->new_nr_entries_in_last_block=
) {
> +			DMERR_LIMIT("%s failed: nr_entries %u < new nr_entries %u",
> +				    __func__, le32_to_cpu(ab->nr_entries),
> +				    resize->new_nr_entries_in_last_block);
> +			unlock_ablock(resize->info, block);
> +			return -EILSEQ;
> +		}
> +
>  		trim_ablock(resize->info, ab, resize->new_nr_entries_in_last_block);
>  		unlock_ablock(resize->info, block);
>  	}
> @@ -549,6 +557,14 @@ static int grow_extend_tail_block(struct resize *res=
ize, uint32_t new_nr_entries
>  	if (r)
>  		return r;
> =20
> +	if (le32_to_cpu(ab->nr_entries) > new_nr_entries) {
> +		DMERR_LIMIT("%s failed: nr_entries %u > new nr_entries %u",
> +			    __func__, le32_to_cpu(ab->nr_entries),
> +			    new_nr_entries);
> +		unlock_ablock(resize->info, block);
> +		return -EILSEQ;
> +	}
> +
>  	fill_ablock(resize->info, ab, resize->value, new_nr_entries);
>  	unlock_ablock(resize->info, block);
> =20

[Severity: Medium]
Can returning -EILSEQ after shadow_ablock() leave the caller with a stale
root pointing to zero-refcount blocks?

Both shrink() (after drop_blocks()) and grow_extend_tail_block() shadow
the tail block before checking ab->nr_entries, decrementing the old
blocks' refcounts.  On -EILSEQ, array_resize() leaves *new_root unchanged,
orphaning the shadowed blocks while the old root points to refcount-0 ones.

Unlike dm-cache, dm-era's metadata_resize() (called from era_preresume())
does not abort its transaction on dm_array_resize() failure.  A subsequent
resume retry re-enters dm_array_resize() with the stale md->era_array_root
and hits a refcount underflow (-EINVAL in sm_ll_dec_bitmap()).

Checking ab->nr_entries read-only via lookup_ablock() before calling
drop_blocks() or shadow_ablock() would avoid mutating resize->root and
space-map refcounts before returning -EILSEQ.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227160311.7991=
2-1-ianwalls0903@gmail.com?part=3D1
