Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656155;
	b=QYXaFPqbF7aEgQgBkJDiyKAOuXFdMqGvQFGjQ3SZENgfA9gm1N3KrYqXF/u0LXt+3O+j
	 rkF71Qj6JYnnR3cf6CurKAE4PdVii52Vh910nKWwzwyPq9KluC2Ggzk4y4IKHKX2CaI9j
	 66MYeB9voACYwjq1wqOEi5YVY1Ax6qpItku7HOUqk0El/JtBDLSmE0MTeRm6ZNz9So9zx
	 tELuv2A7fkmPbgz1M3zDo6/fgfGjk7CFLKzG1viqw4efIAE68RWgCEChOG3Nrm+f0k3Xq
	 XUR2jzrVVoiRkTq4pzsoYGd1ipXacWRp/2FlgbKnfLMrkTVCKvykVo74F9xwiW+H3mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656155;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ft7AtdQctEVKz+0oHXMYTEOE1aef0WVkjufG8ySu+iI=;
	b=lLGE7ATiht0UjYKLv83A8QrHmf6stdp7hfi3U5isP/WIwPvMB2Nydpk8CFGG8p+7s795
	 3UJDCqydCxOiZ6NXsM6fvyseCTfTY4+qjZ0lBTPP/ElUFuPiWDMAMUGScPwgKGhXaTOxq
	 SHPMD4lfhVQGdQ2834rNhilZnJFC5DTYKy/9l21KGxP41SwsWAZzxt0LsCF3mFuFulwwG
	 7fPFkUl8pn3TjO2kqny9X7uHokPVhfNp90UoVc2CNOaUmK/1fD5/NtkxWpjouh4qcQ5Uu
	 qvCMblBf82pa4iTagActLK8rN0Gvk9ZYxMjzQ6Jxhh3SXlTKkjbT4djzShYJmi3j/Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ble4JscI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AB6606A31F
	for <dm-devel@lists.linux.dev>; Wed, 30 Dec 2026 18:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ble4JscI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 622061F000DA;
	Wed, 30 Dec 2026 18:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656154;
	bh=Ft7AtdQctEVKz+0oHXMYTEOE1aef0WVkjufG8ySu+iI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ble4JscI/l3YujKbroytkH1jmLkX2rphygM36hjjgM0AHk6CsRl5PfqPMcOKKQnBZ
	 755+UtSe4LBi8YDx8s3XJXfJfxvZCiVewiI00fyN1NYIhNag01WP0IMoHwWy/C0/Gu
	 OeBw1lhKHZa+74r+HAuxkCxrK/LdWgl0DzIzD3Dwcy4sJDd+QF1JeoOvQIt+UhcSJr
	 ntyGdNLgFTIR72Pn2aTK72dHEjUCdpM4p6b5sixKgv0+91DAmj+fbqF+Qyk7qoDGJm
	 DYhytgZ0nJoF8USzLjFQunGpUb1Ahgc75tBsXdbPZAo85Y37bdwheUlP8qIpwV7055
	 +oCyoNuFj37nQ==
Message-ID: <sashiko-outbox-293196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dm array: don't BUG() on a wrong nr_entries when
 resizing
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?WWFvcWkgR3VvIChOVFUgU2luZ2Fwb3JlKQ==?= <ianwalls0903@gmail.com>, mpatocka@redhat.com, bmarzins@redhat.com, snitzer@kernel.org, agk@redhat.com
Cc: dm-devel@lists.linux.dev, mtsai@redhat.com, hexlabsecurity@proton.me
In-Reply-To: <20261230182938.5859-1-ianwalls0903@gmail.com>
References: <20261230182938.5859-1-ianwalls0903@gmail.com>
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
Date: Wed, 30 Dec 2026 18:42:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dm array: shrink() check_nr_entries() bypassed after
  drop_blocks()
--

commit 3579899fb548f259252e6807afbd92da554f5e30
Author: Yaoqi Guo (NTU Singapore) <ianwalls0903@gmail.com>

dm array: don't BUG() on a wrong nr_entries when resizing

This commit adds check_nr_entries() to validate an array block's nr_entries
via a read-only lookup before shrink() or grow_extend_tail_block() modifies
the btree, returning -EILSEQ instead of hitting BUG_ON() in trim_ablock() or
fill_ablock().

> diff --git a/drivers/md/persistent-data/dm-array.c b/drivers/md/persisten=
t-data/dm-array.c
> index f1afbb89bce6c..3f14927a28c66 100644
> --- a/drivers/md/persistent-data/dm-array.c
> +++ b/drivers/md/persistent-data/dm-array.c

[ ... ]

> @@ -505,6 +535,14 @@ static int shrink(struct resize *resize)
>  	struct dm_block *block;
>  	struct array_block *ab;
> =20
> +	if (resize->new_nr_entries_in_last_block) {
> +		r =3D check_nr_entries(resize, resize->new_nr_full_blocks,
> +				     resize->new_nr_entries_in_last_block,
> +				     resize->max_entries);
> +		if (r)
> +			return r;
> +	}
> +
>  	/*
>  	 * Lose some blocks from the back?
>  	 */

[Severity: Medium]
Can shrink() still hit BUG_ON() in trim_ablock() if drop_blocks() causes
shadow_ablock() to resolve a different array block than check_nr_entries()
did?

node_check() in dm-btree-spine.c does not reject duplicate btree keys, and
bsearch() in dm-btree.c returns mid immediately on mid_key =3D=3D key.  When
drop_blocks() removes a trailing key, the leaf's nr_entries shrinks and
changes the mid index bsearch() selects for a duplicated key.

For example, consider a single-leaf btree root with keys [0, 0, 1] pointing
to [block_A (nr_entries=3D10), block_B (nr_entries=3D100), block_C] when
shrinking across a block boundary to new_nr_full_blocks =3D 0 and
new_nr_entries_in_last_block =3D 50:

- check_nr_entries() looks up key 0 with hi =3D 3, gets mid =3D 1 (block_B),
  and passes.
- drop_blocks() deletes key 1, leaving keys [0, 0] with hi =3D 2.
- shadow_ablock() looks up key 0 with hi =3D 2, gets mid =3D 0 (block_A), a=
nd
  passes it to trim_ablock(), hitting
  BUG_ON(new_nr > le32_to_cpu(ab->nr_entries)).

Re-checking ab->nr_entries after shadow_ablock() (while keeping the earlier
check_nr_entries() for clean rollback on a normal corrupted tail block)
would close this gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230182938.5859=
-1-ianwalls0903@gmail.com?part=3D1
