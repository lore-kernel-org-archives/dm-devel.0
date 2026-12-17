Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484383;
	b=l4fQDdxYiAUo15NcCNGubkePwmiSYZVcygByIYlErHbu98+0mjpn8nlDby+UWLxAT6Hj
	 IEjOVd0jv2LgpO2AOXqkHaqfYkKKjKv0/U8kPoXJpvLK8Iwjq0ewqexDm17d1u8UhJ0cA
	 UwY45l+qLNQrKwpfdEiA/izFYTJTD+PZwpYP87SuTMhSeqTZuOkk/ZQ1mHsHnm2yKkhSK
	 ZOI+H2RST1fL7jnzXAenL2zCDMe0Lr1RhPDGlFKB9xMoQbGKAWq89teA6QKQI0VXbNT7e
	 d4xaMuFZ6R+AhjZw8WZaH7W4A3D6jFs8nVk+RIKMTgZvcsR+fGEnQXswi8dLlQAQylA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484383;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sz9GebitOKtExTh7HB/dUqSkbiu43nfaI/yVmahbzR0=;
	b=Wuirl+5V8R7uNMIgtCrRAzMMAe+/2ckOEovJW9GZPtyHee5rkZq1wl6HYIT7mZ/aPXgf
	 vwTZyXC1rj2liW2mUC/eBKqs3mbm1eYHULDQuWqpD7Y5s0iNuf/lb9CVOVwXFGvOy0mRL
	 JLCNJsUrNilt8WXm8pQnhzrzJ5MdH8yKYcD8JbcxQZDUgMLY9rUbXxEICNqzLaPGk38uH
	 gMTp/NFEdpfdCMyw+nj9bSgojGHXl30MsCt8dxCCR/HhoLCzcHWLcOGihByXQ0z1Bugf9
	 0Qs7nVukw+fQeQk6Pm2cRDOewNursUdg072cXdnsc8DkyGteVV0aw5IDzEd/fcy/syA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUvfDw8X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30C7606A31D
	for <dm-devel@lists.linux.dev>; Thu, 17 Dec 2026 05:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUvfDw8X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15ABC1F00936;
	Thu, 17 Dec 2026 05:13:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797484383;
	bh=sz9GebitOKtExTh7HB/dUqSkbiu43nfaI/yVmahbzR0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AUvfDw8Xkav9kOcgUrSB8pda5nunc7qkr48mmCvll8XRyon7sItXVmvabT0C+uXF3
	 7K6KgFQc+gHT4LxVE8L2xcCJqrJDJKfavEXRUyPSFpiwgnoKxmOaGGGp+t0G89McGN
	 qROM5BcBjao3WrjbUkE2eZYaW763vLTxJ85KR4AZY5jTYgMYwR281hWqAHvH6iMEhC
	 Uk3qO6PuZgk2nBAAVJbKR/AriQaAfFubP0OmlYVkTXjLgTaqxQOl8AI5+Lac2Do+P5
	 1uc3sxlBNEUGm2gSYEAY6V6nGuLrBHnGZZrIPv+v0CfSCwLBG4IIhOR6HRjjcFX+9r
	 QYoMhQHfIQY4w==
Message-ID: <sashiko-outbox-274493@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dm-crypt: serialize key manipulation, table status,
 and suspend/resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>, "Alasdair Kergon" <agk@redhat.com>, "Mike
 Snitzer" <snitzer@kernel.org>, "Mikulas Patocka" <mpatocka@redhat.com>, "Benjamin
 Marzinski" <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev
In-Reply-To: <20261217050214.488-1-luob87709@gmail.com>
References: <20261217050214.488-1-luob87709@gmail.com>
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
Date: Thu, 17 Dec 2026 05:13:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dm-crypt: crypt_preresume() clears DM_CRYPT_SUSPENDED too
  early
- [Low] dm-crypt: explicit GFP_NOIO used instead of scoped
  memalloc_noio_save()
--

commit d98abbc49e4dcfce6c71132a23c0fb1b3276af8c
Author: Bin Luo <luob87709@gmail.com>

dm-crypt: serialize key manipulation, table status, and suspend/resume

This commit adds a per-target key_lock mutex to dm-crypt to serialize key
manipulation in crypt_message(), table status output in crypt_status(),
and suspend/resume flag transitions.  It also moves keyring lookups and
key buffer allocations outside key_lock and clears DM_CRYPT_SUSPENDED
inside crypt_preresume().

> diff --git a/drivers/md/dm-crypt.c b/drivers/md/dm-crypt.c
> index 010a720208031..1672a2940797d 100644
> --- a/drivers/md/dm-crypt.c
> +++ b/drivers/md/dm-crypt.c

[ ... ]

> @@ -3637,26 +3683,124 @@ static void crypt_postsuspend(struct dm_target *=
ti)
>  {
>  	struct crypt_config *cc =3D ti->private;
> =20
> +	mutex_lock(&cc->key_lock);
>  	set_bit(DM_CRYPT_SUSPENDED, &cc->flags);
> +	mutex_unlock(&cc->key_lock);
>  }
> =20
>  static int crypt_preresume(struct dm_target *ti)
>  {
>  	struct crypt_config *cc =3D ti->private;
> +	int ret =3D 0;
> =20
> +	mutex_lock(&cc->key_lock);
>  	if (!test_bit(DM_CRYPT_KEY_VALID, &cc->flags)) {
>  		DMERR("aborting resume - crypt key is not set.");
> -		return -EAGAIN;
> +		ret =3D -EAGAIN;
> +	} else {
> +		/*
> +		 * Atomically close the key-manipulation window once the key
> +		 * has been verified so a concurrent "key wipe" cannot race
> +		 * between preresume and live I/O resumption.
> +		 */
> +		clear_bit(DM_CRYPT_SUSPENDED, &cc->flags);
>  	}
> +	mutex_unlock(&cc->key_lock);
> =20
> -	return 0;
> +	return ret;
>  }

[Severity: Medium]
Can clearing DM_CRYPT_SUSPENDED in crypt_preresume() leave an earlier
dm-crypt target stuck out of sync with a suspended device?

In a multi-target table, dm_table_resume_targets() aborts on the first
preresume() failure without rolling back earlier targets, leaving
DMF_SUSPENDED set.  If a later dm-crypt segment fails preresume(), the
earlier target loses DM_CRYPT_SUSPENDED while the device stays suspended.

Because do_suspend() and dm_suspend() will not re-run crypt_postsuspend()
on an already-suspended device, later "key set" and "key wipe" messages
to that target fail with -EINVAL until the device is resumed or the table
is replaced.

[ ... ]

> +	if (cc->key_size) {
> +		key_buf =3D kmalloc(cc->key_size, GFP_NOIO);
> +		if (!key_buf) {
> +			memzero_explicit(key, key_string_len);
> +			return -ENOMEM;
> +		}
> +	}
> +
> +	/*
> +	 * Perform keyring lookup and allocations outside cc->key_lock so
> +	 * waiting on key construction or memory reclaim cannot deadlock
> +	 * against crypt_status() or dm_resume().
> +	 */
> +	if (key[0] =3D=3D ':') {
> +		ret =3D crypt_get_keyring_key(cc, key + 1, key_buf,
> +					    &new_key_string);
> +		memzero_explicit(key, key_string_len);
> +		if (ret)
> +			goto out_free;
> +	} else {
> +		if (cc->key_size &&
> +		    (key_string_len !=3D cc->key_size * 2 ||
> +		     hex2bin(key_buf, key, cc->key_size) < 0)) {
> +			memzero_explicit(key, key_string_len);
> +			ret =3D -EINVAL;
> +			goto out_free;
> +		}
> +		memzero_explicit(key, key_string_len);
> +	}
> +
> +	noio_flag =3D memalloc_noio_save();

[Severity: Low]
Should memalloc_noio_save() start before allocating key_buf and calling
crypt_get_keyring_key() instead of passing GFP_NOIO explicitly?

Scoped memalloc_noio_save()/memalloc_noio_restore() is preferred over
explicit GFP_NOIO.  Starting the scope only after crypt_get_keyring_key()
also leaves request_key() outside PF_MEMALLOC_NOIO while suspended.

Moving it earlier would cover request_key() and let
crypt_get_keyring_key() and constructor-only crypt_set_keyring_key() keep
GFP_KERNEL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217050214.488-=
1-luob87709@gmail.com?part=3D1
