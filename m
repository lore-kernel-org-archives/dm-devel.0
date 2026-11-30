Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001250;
	b=MGrPyaGb319Pacacggqa3hBZvaELAPD3CScYYLJAYO9zmXxZfsQ9XxxQuQBoflTNlP5p
	 kjDh5j+IUcXn8DrwMJcP8HVH8saj6oNr56HBXWPlP51rCV5XD2WBvkKDQDPhJHtzDHeqv
	 MuxHET7TYwHso0weYZ+3uWWeHJv/IS53FLwU/sfFY4yymUP4AgVlgNvL+gTj/hSTZNGl8
	 xYPwvnnUVvxrHeNHB32iCoxAgrD7yizfwkeuEMHjRoy5Uv5g4LyhDIcKBmid5NNXNBcOV
	 9T/QgCi/nR4050hiuepqWOIyFqw8zOOce3Hr7kPZr0CD4bASiuDiw8CpRncpm/jifTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001250;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NRc2nuUtY44K7ipw4JplCjw1ZacrqzAE+F2kQ+Z0/u0=;
	b=rP7B7nWU5AOTTzqF4n3CS4dubzP+nh94dxa6As66yjuwgRW1j8voSSd2KA+g3J81f9hA
	 Y/D0tZZ4LdjIx7Zn1nEPF2xQn4tvugL+FV+hhwJIzl1o3kc8e4DvxOdyLhhiQWsW5xhbB
	 OeACc3aucfbH9XdUxi+kaWcrKiZ+vEaLULP2sQUsqGxnxoloG5cBXYpA2jMzjfhNewFiT
	 JbgSVyPTxoK256V0aP0cEedKa3gl+1cNiW9Uh/nQP7x8lDWVRxQq/7gPpfDBEEdtqZySy
	 MxXAFxHArxKllXHCfkY7eZnl7uDJQpHwtJHaKyghPItSetUyzxfPMF6ZQMLc14JunLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TisrLYeR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DCCFA606A31C;
	Mon, 30 Nov 2026 01:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TisrLYeR
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 64A661F00899;
	Mon, 30 Nov 2026 01:14:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796001250;
	bh=NRc2nuUtY44K7ipw4JplCjw1ZacrqzAE+F2kQ+Z0/u0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TisrLYeRM3dC9iE1lzvdxUsHNaO7yZinXQ9x+n5MRJdrfi7O5wZU35dlT3/oCM614
	 zVHtYNbpFZWUU2in7sDMxwgduYJIwNYX2DWPE4joiyaEywluLeedkAB5/sfgh4GF4c
	 TuDv1vA9glc/js43eodAi7/pjGbYRaQgdb8j9aC2fBWFS9AixfaJweg7Y94SbzaThN
	 TC4Yhod5vAoAs8MStLMm/N7P/o0HwPx2QViS36MhU1Y5dlEuVrXXXyy3UJZ7JgwZ9z
	 o6Lr/DnKUq4o260ty2A8aY8eGIu/VF7ioeoUTQU8VrTnKDacYL8e8uSQ1TguZULt2H
	 OHX/NkiZVRGnw==
Date: Mon, 30 Nov 2026 03:14:06 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: keyrings@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-crypto@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Alasdair Kergon <agk@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	David Laight <david.laight.linux@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	James Prestwood <prestwoj@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>,
	Jonathan McDowell <noodles@meta.com>,
	Lukas Wunner <lukas@wunner.de>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH v6 00/18] KEYS: trusted: asymmetric keys
Message-ID: <awzN3mJnVJWckleF@kernel.org>
References: <20261128215621.2253928-1-jarkko@kernel.org>
 <20261129232320.GC2118@sol>
 <awzLfoBjOrymaUmx@kernel.org>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awzLfoBjOrymaUmx@kernel.org>

On Mon, Nov 30, 2026 at 03:04:03AM +0200, Jarkko Sakkinen wrote:
> On Sun, Nov 29, 2026 at 03:23:20PM -0800, Eric Biggers wrote:
> > On Sat, Nov 28, 2026 at 11:56:02PM +0200, Jarkko Sakkinen wrote:
> > > OVERVIEW
> > > ========
> > > 
> > > Extend TPM 2.0 trusted keys to load ASN.1 TPMKey [1] asymmetric keys
> > > (OID_TPMLoadableKey, 2.23.133.10.1.3) for RSA (2048/3072/4096) and ECC
> > > (NIST P-256/P-384/P-521), and expose keyctl pkey-operations directly on
> > > key_type_trusted. In addition, extend TPMKey support to derive a
> > > transient TCG H-2 NIST P-256 primary key on the fly for 0x40 permanent
> > > hierarchy handles (such as TPM2_RH_OWNER).
> > > 
> > > This allows provisioning an asymmetric key whose private portion stays
> > > sealed to the TPM rather than sitting in plaintext on disk or in kernel
> > > memory, while letting privileged setup load the blob into a keyring and
> > > grant signing or decryption access via KEYCTL_PKEY_* without exposing
> > > /dev/tpm0, /dev/tpmrm0, or a userspace PKCS#11 stack. For example, a
> > > UEFI Secure Boot Machine Owner Key (MOK) used for local module signing
> > > can have its X.509 certificate enrolled into MokList while its private
> > > key is wrapped into an OID_TPMLoadableKey blob and shredded from disk;
> > > network daemons such as iwd can similarly authenticate with TPM-bound
> > > client keys.
> > 
> > Though patch 2 is nice, the feature patches 8-18 seem to add a lot of
> > unprivileged attack surface.  Unprivileged processes will be able to do
> > add_key("trusted", ...), then KEYCTL_PKEY_* to do expensive TPM
> > operations or attack the new ASN.1 and TPMT_PUBLIC parsers.
> 
> I don't mind restricting these. It's just that I neither found any cap
> check from the pre-existing trusted keys either. Except in pcrlock().
> 
> > 
> > At the very least CONFIG_TRUSTED_KEYS_ASYMMETRIC needs to be default n,
> > just like CONFIG_ASYMMETRIC_KEY_PKEY.
> 
> I'm open to that but I don't think that the wider problem is just
> asymmetric keys.
> 
> > 
> > But the motivation (over using the existing /dev/tpm*) seems suspect.
> > Is anyone actually planning to use this, and if so, why?  And why does
> > the entire flow including add_key() need to be usable by an unprivileged
> > user, and even support things like public key operations that do not
> > need the TPM at all?
> 
> I do see benefits for daemons that use keyring for certificate logins
> and MOK keys. Remains to be seen and however it is, it is fine by me.
> This is still very reusable code.
> 
> Uninvestigated and possibly wrong but it is at least within odds that
> tpm2-sessions and lockdown-hibernate could be bended also to use trusted
> key instances instead of ad-hoc protocol code.
> 
> Patch 1 and 2 can be applied regardless of how this goes.

This one cherry-picked would be really nice too:

    KEYS: trusted: Allow ASN.1 TPM2 sealed data shorter than MIN_KEY_SIZE

    tpm2_unseal_cmd() rejects unsealed payloads shorter than MIN_KEY_SIZE (32
    bytes) with -EFAULT even when loading an ASN.1 TPMKey (OID_TPMSealedData,
    2.23.133.10.1.5) blob.

    While kernel-generated trusted keys ("new <keylen>") and legacy old_format
    blobs are at least 32 bytes long, external TPM2 tools allow sealing any
    non-empty payload up to 128 bytes.

    Keep MIN_KEY_SIZE for legacy old_format blobs and accept 1..MAX_KEY_SIZE
    bytes for ASN.1 TPMKey sealed blobs.

    Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

Makes user space tooling compatible across the board. Or I actually
would use this. I only now realized that it should be probably like 
patch number 3.

Br, Jarkko
