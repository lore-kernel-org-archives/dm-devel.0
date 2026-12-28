Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461741;
	b=0wgsjk/s5LkIHGZewWDjVMryxkBVYOGNWmk2v9tTvAiwSA06XGEHZNJygZgvrtUL5cBg
	 1Y94A1tq9sHYBo4Bwh6+quzFmamf3Unk5AfqywSljdwI/Lv+yjenriMLDo2lJbBdd20IR
	 t2yYX2U8nsioeV32LUiNCxbel/n6YwfICmBJnUypFfh1hci6ScdwAWoojH1KCZvdfZdhv
	 C5rme+nVvvd05lH9lLY+E7+6LNyj7u9AuERd+zMiCYhT6d/h19qbMvt/XCgyMemn6RkxM
	 0dedGHExQ5vfGyQgoJPJWLiI/vU8nSZABigy0EOLAXfsasfn/vrGTBBe4nEcHEIdaAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461741;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jvbnoZK7tFUBFILcfAWSBzny2sruZ4aFRNxN0cy1j7U=;
	b=bIP0LzMRgwvRMZHvYBjPjvtgoiVGWBP95vo2YPddLQGZgnfyLlOqoKXByHVPq90cum2k
	 M/kxRV6uz2p9x+Ng7g9Lj3PdhR3kt/E1d0qXlsG4O3ZK89FrAqaUJYyi0hZcs7oavzOHg
	 KJP5mfgpTCVktbyKbX544QCCP+Ob8/thtJxMM55X2NCV4oug8YmorXv+tmLrBM63bOT2w
	 lQxQKWC5n85iP0iyLq2yowyONVK9UIwErZmwCVRc3iT9aAcSaXmr8QyUObDv+IUAt+lVP
	 bbp9RpnkCVusa0LwgNP4yYhJVkye1aWUbiaiPQ60uRYVy8bUnp1ZLd39zJRxtdLx4Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.win;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F2A606A31F
	for <dm-devel@lists.linux.dev>; Mon, 28 Dec 2026 12:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13F2A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.win
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86649c37069so3574979a34.3
        for <dm-devel@lists.linux.dev>; Mon, 28 Dec 2026 04:42:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461740; x=1799066540;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jvbnoZK7tFUBFILcfAWSBzny2sruZ4aFRNxN0cy1j7U=;
        b=hririlUvjFtrSR4Eu4kqK7vnGSNtz+kDnwcbPOLnqdXYtlDWk6KywowPSMsn33+KZr
         2DKQ1Pn6J5i5XDYEfGz4/I24AaiNvXR8ftN8KVO60mCXVX4R6Gt5SYuXNu2gNuGJZBSL
         yH5X3fOQ2BGo+N8yfFvymfetRjCGulYoPboKg14zwdGWKHrwrWDJtGxyo19yqGvEDOHq
         AdhGEw8qDiOMaKlDCvhjrQxU/uEY+e1DMpbShDmQMLo4IolVfepEkeAmmb1UJM94NcnM
         Sp/mCbaZ7GG4Y2/Hrt3s8AFQZk+QS7tUlmuOYlSS6zMFS+GDzBbsUe6EMZrK0LxsEdH/
         9eDA==
X-Forwarded-Encrypted: i=1; AL+hErE22eCt3VX3VbfstQrBAh02MVPWGZ9iGrnyNAGztDENAI3nWEW4JLTiBjqof07SlWHqsjFn54a2Eg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEuQaPBqGo7J0XLG0S0TL8KRkSX0YdV6NMw1L67O/qp5M+qT9TX
	pEFLUk/opca7r5BchjPLS9HR7UiWDctD2tfh8Lvx9OkcP1PFVkIaxuc373RL/IVSCLg=
X-Gm-Gg: AZFdTZdEBaximVCHmyogJh0m5I1IBlXykutbdJmWVn4c01+s/Al19s9+8ubQQbrjZA8
	vQNagySgfyzpWYRQZeXroDNvpsVuMkDnZhxvO9VmnNBqZ7Ty7rrhy64u+gaiu81thlMuUkNSJ2h
	MKl97uQT5po5ZNClJ9i9AbJdcC1FpEFJzZ6SNqvetM5c/R8+O+XimflruT6ymk1iEpwuKmXM3Df
	LGRmbyPjS2W8RDX5nNSvpvqP8ZSUxOdENlWvURSH7OKKreHcv9xOpDdyUYHfgpv9D5biPL6Elp0
	J3C6XG0/ulKHqJyNYx5BVk9NZVP0R1svmTP3I1il4FjmHKpCUxjWCNgQZASzFVHAhhIfI/xvAXt
	vc33e5nMRIgfhL/UsM8tMkDW/2G8XPnYceezEhR1oLQaTmeJMGEhX7sFlg119C8saQgXwX5cfJt
	bj3ylEyx/4naWyY2qoVUzu97xlPGoE9Q50t0qngILrAiGy4tPcAby57McKTBwhgnNDS3vMTatFC
	+rlMXaHhSiiO3ls0QZ4OQBYi8RdJLSNsMRtCwb11Vmtt8NeyfmiQata/IXrsAlchToXTRMW+m8k
	b/BcRmM65XO6xa+pXmwW8VR1rW3JYgAwH51up9LIewg00YBPVOy4zTfwAvQSKJHEQGzCe2tP4hJ
	Qs61oeI0=
X-Received: by 2002:a05:6830:680b:b0:868:601d:bb39 with SMTP id 46e09a7af769-868601dbd44mr2047338a34.13.1798461739875;
        Mon, 28 Dec 2026 04:42:19 -0800 (PST)
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com. [209.85.210.43])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm26559125a34.23.2026.12.28.04.42.19
        for <dm-devel@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 04:42:19 -0800 (PST)
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-865d82bfaecso3263514a34.1
        for <dm-devel@lists.linux.dev>; Mon, 28 Dec 2026 04:42:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF8e+rsbTM/Ezm+2VAN9s6YLxkmDoQsXQA1T4ACYSW2QUrMlEu2jXE/EGQX54k/BXAkXL6zDQJ0MA==@lists.linux.dev
X-Received: by 2002:a05:6830:4120:b0:866:bd9c:b73d with SMTP id
 46e09a7af769-866bd9cb9b6mr10434933a34.25.1798461739218; Mon, 28 Dec 2026
 04:42:19 -0800 (PST)
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227070123.46943-1-laveeshb@laveeshbansal.com>
In-Reply-To: <20261227070123.46943-1-laveeshb@laveeshbansal.com>
From: Ignat Korchagin <ignat@linux.win>
Date: Mon, 28 Dec 2026 12:42:08 +0000
X-Gmail-Original-Message-ID: <CAOs+rJWbaco7D_XXr6hGpdHQwVu9D4f=T=S6fGB0d9qJaX7Rmg@mail.gmail.com>
X-Gm-Features: Aa3M54oVcN7iPoVekdQfTjVW0KSEtI1Zgmsaq_8UWEAStxT9kMxVmlkBQ8UcYpk
Message-ID: <CAOs+rJWbaco7D_XXr6hGpdHQwVu9D4f=T=S6fGB0d9qJaX7Rmg@mail.gmail.com>
Subject: Re: [PATCH] dm-crypt: fix sleep in atomic context with eboiv and elephant
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski <bmarzins@redhat.com>, 
	Milan Broz <gmazyland@gmail.com>, Eric Biggers <ebiggers@kernel.org>, 
	Yu Junzhe <junzheyu1@gmail.com>, dm-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 7:01=E2=80=AFAM Laveesh Bansal
<laveeshb@laveeshbansal.com> wrote:
>
> Reading from an eboiv or elephant device with no_read_workqueue triggers
> "sleeping function called from invalid context" and can panic with an
> asynchronous cipher. With the flag, reads are decrypted in atomic context=
.
> The IV generator cannot run there as it allocates with GFP_NOIO and waits

So maybe the optimisation for cbc(aes) belongs in the eboiv generator
code instead and the patch here just disables it for other ciphers?

> for its cipher.
>
> With cbc(aes) the IV is one AES block. Use the AES library to make it for
> reads and writes since the library does not sleep. With other ciphers
> decrypt reads in the workqueue.
>
> Fixes: 39d42fa96ba1 ("dm crypt: add flags to optionally bypass kcryptd wo=
rkqueues")
> Cc: stable@vger.kernel.org # 7.1+
> Reported-by: Yu Junzhe <junzheyu1@gmail.com>
> Closes: https://lore.kernel.org/r/20261201043001.269-1-junzheyu1@gmail.co=
m
> Signed-off-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
> ---
> Notes:
>
> I tested on arm64 and x86_64. Reads splatted without the patch and worked
> with it.
>
> I also ran 6 read workloads 3 times each with null_blk on x86_64. With th=
e
> flag set, 4k eboiv reads were about 13% faster and no workload got slower=
.
>
> I tagged stable for 7.1+ only. On older kernels, the patch would need
> to be reworked.
>
> I used an LLM to help me with the research, the initial code, tests and
> reviews. I did the final changes and reviews myself.
>
>  drivers/md/dm-crypt.c | 63 +++++++++++++++++++++++++++++++++++++++----
>  1 file changed, 58 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/md/dm-crypt.c b/drivers/md/dm-crypt.c
> index 010a720208031..539b18555e7b2 100644
> --- a/drivers/md/dm-crypt.c
> +++ b/drivers/md/dm-crypt.c
> @@ -180,6 +180,7 @@ struct crypt_config {
>                 struct iv_tcw_private tcw;
>                 struct iv_elephant_private elephant;
>         } iv_gen_private;
> +       struct aes_enckey *eboiv_key;
>         u64 iv_offset;
>         unsigned int iv_size;
>         unsigned int sector_size;
> @@ -321,6 +322,11 @@ static struct crypto_aead *any_tfm_aead(struct crypt=
_config *cc)
>         return cc->cipher_tfm.tfms_aead[0];
>  }
>
> +static unsigned int crypt_subkey_size(struct crypt_config *cc)
> +{
> +       return (cc->key_size - cc->key_extra_size) >> ilog2(cc->tfms_coun=
t);
> +}
> +
>  /*
>   * Different IV generation algorithms:
>   *
> @@ -720,6 +726,12 @@ static int crypt_iv_random_gen(struct crypt_config *=
cc, u8 *iv,
>         return 0;
>  }
>
> +static void crypt_iv_eboiv_dtr(struct crypt_config *cc)
> +{
> +       kfree_sensitive(cc->eboiv_key);
> +       cc->eboiv_key =3D NULL;
> +}
> +
>  static int crypt_iv_eboiv_ctr(struct crypt_config *cc, struct dm_target =
*ti,
>                             const char *opts)
>  {
> @@ -733,9 +745,35 @@ static int crypt_iv_eboiv_ctr(struct crypt_config *c=
c, struct dm_target *ti,
>                 return -EINVAL;
>         }
>
> +       /* Other ciphers go through the crypto API, which can sleep */
> +       if (strcmp(crypto_tfm_alg_name(crypto_skcipher_tfm(any_tfm(cc))),
> +                  "cbc(aes)")) {
> +               clear_bit(DM_CRYPT_NO_READ_WORKQUEUE, &cc->flags);

Maybe use pr_xxx() here to notify the system admin that the flag they
configured is being disabled, because of incompatible crypto

> +               return 0;
> +       }
> +
> +       cc->eboiv_key =3D kmalloc_obj(*cc->eboiv_key);
> +       if (!cc->eboiv_key)
> +               return -ENOMEM;
> +
>         return 0;
>  }
>
> +static int crypt_iv_eboiv_init(struct crypt_config *cc)
> +{
> +       if (!cc->eboiv_key)
> +               return 0;
> +
> +       return aes_prepareenckey(cc->eboiv_key, cc->key,
> +                                crypt_subkey_size(cc));
> +}
> +
> +static void crypt_iv_eboiv_wipe(struct crypt_config *cc)
> +{
> +       if (cc->eboiv_key)
> +               memzero_explicit(cc->eboiv_key, sizeof(*cc->eboiv_key));
> +}
> +
>  static int crypt_iv_eboiv_gen(struct crypt_config *cc, u8 *iv,
>                             struct dm_crypt_request *dmreq)
>  {
> @@ -747,6 +785,16 @@ static int crypt_iv_eboiv_gen(struct crypt_config *c=
c, u8 *iv,
>         int err;
>         u8 *buf;
>
> +       if (cc->eboiv_key) {
> +               __le64 block[2] =3D {
> +                       cpu_to_le64(dmreq->iv_sector * cc->sector_size),
> +               };
> +
> +               /* Same as CBC encryption of one zero block with this IV =
*/
> +               aes_encrypt(cc->eboiv_key, iv, (const u8 *)block);
> +               return 0;
> +       }
> +
>         reqsize =3D sizeof(*req) + crypto_skcipher_reqsize(tfm);
>         reqsize =3D ALIGN(reqsize, __alignof__(__le64));
>
> @@ -776,6 +824,7 @@ static void crypt_iv_elephant_dtr(struct crypt_config=
 *cc)
>
>         kfree_sensitive(elephant->key);
>         elephant->key =3D NULL;
> +       crypt_iv_eboiv_dtr(cc);
>  }
>
>  static int crypt_iv_elephant_ctr(struct crypt_config *cc, struct dm_targ=
et *ti,
> @@ -1015,6 +1064,11 @@ static int crypt_iv_elephant_init(struct crypt_con=
fig *cc)
>  {
>         struct iv_elephant_private *elephant =3D &cc->iv_gen_private.elep=
hant;
>         int key_offset =3D cc->key_size - cc->key_extra_size;
> +       int r;
> +
> +       r =3D crypt_iv_eboiv_init(cc);
> +       if (r)
> +               return r;
>
>         return aes_prepareenckey(elephant->key, &cc->key[key_offset], cc-=
>key_extra_size);
>  }
> @@ -1024,6 +1078,7 @@ static void crypt_iv_elephant_wipe(struct crypt_con=
fig *cc)
>         struct iv_elephant_private *elephant =3D &cc->iv_gen_private.elep=
hant;
>
>         memzero_explicit(elephant->key, sizeof(*elephant->key));
> +       crypt_iv_eboiv_wipe(cc);
>  }
>
>  static const struct crypt_iv_operations crypt_iv_plain_ops =3D {
> @@ -1076,6 +1131,9 @@ static const struct crypt_iv_operations crypt_iv_ra=
ndom_ops =3D {
>
>  static const struct crypt_iv_operations crypt_iv_eboiv_ops =3D {
>         .ctr       =3D crypt_iv_eboiv_ctr,
> +       .dtr       =3D crypt_iv_eboiv_dtr,
> +       .init      =3D crypt_iv_eboiv_init,
> +       .wipe      =3D crypt_iv_eboiv_wipe,
>         .generator =3D crypt_iv_eboiv_gen
>  };
>
> @@ -2366,11 +2424,6 @@ static int crypt_alloc_tfms(struct crypt_config *c=
c, char *ciphermode)
>                 return crypt_alloc_tfms_skcipher(cc, ciphermode);
>  }
>
> -static unsigned int crypt_subkey_size(struct crypt_config *cc)
> -{
> -       return (cc->key_size - cc->key_extra_size) >> ilog2(cc->tfms_coun=
t);
> -}
> -
>  static unsigned int crypt_authenckey_size(struct crypt_config *cc)
>  {
>         return crypt_subkey_size(cc) + RTA_SPACE(sizeof(struct crypto_aut=
henc_key_param));
>
> base-commit: ddbc383fddf8bd27e9e49401ce775f5ec80b8fbe
> --
> 2.43.0
>

Ignat
