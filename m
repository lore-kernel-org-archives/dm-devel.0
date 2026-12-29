Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549217;
	b=CDEwMJQpfBsScS0cJoE73AWUsHloFMlh3V2rExgrUQE5JUIWTcWairX4K/S/PkYUBXIJ
	 gjeNekLBDesDQk4TwY37vkCi2lzi+YUC+eY2r0WnLUkGZA28vJhKReFvcjPuIo+2YSfv2
	 tj+SdV7cTRV2CsIb82QK0ejq/RDl3DWM6tWgwcwCdJ1/4cL9CuqcGinSr8NVTX/dndGO5
	 1WYvlZO0hP7vmFjfYj06X7a81zHmdWruY1VxtPmYjnUQFxoeM688TbrPopyXff4tPsVUn
	 JuF/M8hGYOaE9jAHztxVXJcFD0+fz0hLzP7kRMIgtDrTSf0mRRQ3waLzOv9QryQMiwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549217;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eB912V3F8bXStyjDnzKOEyre+iBymUhNFaUzeFpvF70=;
	b=xV1YsOlTu3qwszUMPkfDGXBEnk4GEkb1jd6UrY/QTNiVDW5wntPjN/OEMRJ3FAvX1xcJ
	 BGjsZejYrlFgKYelWOz4YBNQ96NWdNC8wt2LLZDoF0BCbzQzRB8ihfwWMru8C3H/aPfkE
	 l11WdYdzhBt/5JJQPeOc/EJF7Vn86aHBJngwgZ+kUnNH4mCXzjQqLHc+ry0hCW1UWM4ii
	 cPleF5jH6toD1LtiZVTRf9Wist+AI032Jny4jf/lsV7CxAVPAY5UW8gBg/tAGPU+yxS1u
	 UZ7tRqLw8P5sKzpL+wa/QDJGHlwxaWqQn6CpQv1RWvJ92x0nQVm2/A3t9vstrZOXT+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GikGps6Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BFB0606A684;
	Tue, 29 Dec 2026 13:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GikGps6Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEBF11F000DA;
	Tue, 29 Dec 2026 13:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549216;
	bh=eB912V3F8bXStyjDnzKOEyre+iBymUhNFaUzeFpvF70=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GikGps6ZsK2mo/PxxGVxsboST2U41uQxtra+XC/j5l/Z+pgRUipK1ltjgye5Hjap2
	 z52kwiwcoLtPgOpgjQlTLrFd4pfGkaL3fAwH03NTRXUibjQE/gX8RZJo1wfE73ER9S
	 kSmqyv20LPfVa/rrrobMg8ZlamWkR8+7ZC/nUjzvA4LuRNk52s7fw8IwTUmjFv8pQV
	 EuE8MOp697J20+ABF+2vGfiSfWG8jwsw+Nx1nMBoq0egRn81yL/NhSahcF32NcDdLw
	 Y14HUl+94323D68d+ap2zeYrIya7+fGMNagqcemvyHOT5sz8DfX4KpomtsZqzdfXjO
	 KNvSZKfcT32+Q==
Message-ID: <sashiko-outbox-291551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dm-verity: keep restricted keyrings across
 module reloads
Reply-To: sashiko-reviews@lists.linux.dev
To: luca.boccassi@gmail.com
Cc: keyrings@vger.kernel.org, brauner@kernel.org, dm-devel@lists.linux.dev
In-Reply-To: <20261229124831.1309521-1-luca.boccassi@gmail.com>
References: <20261229124831.1309521-1-luca.boccassi@gmail.com>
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
Date: Tue, 29 Dec 2026 13:00:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] keys: missing KEY_FLAG_INVALIDATED check in
  keyring_restrict()
--

commit 3bb2cfca5f76eb5ad53f8a7f2d5b98391d92a1ee
Author: Luca Boccassi <luca.boccassi@gmail.com>

dm-verity: keep restricted keyrings across module reloads

This commit moves ownership of the dm-verity keyring into the keys subsystem
so that a restricted keyring survives dm-verity module reloads, and
serializes keyring_restrict() against revocation on unload.

[ ... ]

> diff --git a/security/keys/keyring.c b/security/keys/keyring.c
> index 7143f3079d200..18b881d1be331 100644
> --- a/security/keys/keyring.c
> +++ b/security/keys/keyring.c

[ ... ]

> @@ -1071,7 +1072,9 @@ int keyring_restrict(key_ref_t keyring_ref, const c=
har *type,
>  	down_write(&keyring->sem);
>  	down_write(&keyring_serialise_restrict_sem);
> =20
> -	if (keyring->restrict_link) {
> +	if (test_bit(KEY_FLAG_REVOKED, &keyring->flags)) {
> +		ret =3D -EKEYREVOKED;
> +	} else if (keyring->restrict_link) {
>  		ret =3D -EEXIST;
>  	} else if (keyring_detect_restriction_cycle(keyring, restrict_link)) {
>  		ret =3D -EDEADLK;

[Severity: Medium]
Should keyring_restrict() also check KEY_FLAG_INVALIDATED under keyring->se=
m?

keyctl_restrict_keyring() checks for invalidation in lookup_user_key() befo=
re
calling keyring_restrict().  If key_invalidate() runs before
keyring_restrict() acquires keyring->sem, restrict_link is installed on the
invalidated keyring instead of returning -ENOKEY:

CPU0                               CPU1
keyctl_restrict_keyring()
  lookup_user_key()
    key_validate()
                                   keyctl_invalidate_key()
                                     key_invalidate()
                                       down_write_nested(&key->sem, 1)
                                       set KEY_FLAG_INVALIDATED
                                       up_write(&key->sem)
  keyring_restrict()
    down_write(&keyring->sem)
    keyring->restrict_link =3D ...  <-- installed on invalidated keyring

For dm-verity, key_register_dm_verity_keyring() grants KEY_USR_SEARCH witho=
ut
KEY_ALLOC_SET_KEEP, so root can invalidate .dm-verity.  If that races with
sealing, key_unregister_dm_verity_keyring() retains the invalidated keyring
across reloads and KEY_SPEC_DM_VERITY_KEYRING lookups fail with -ENOKEY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229124831.1309=
521-1-luca.boccassi@gmail.com?part=3D1
