Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000643;
	b=P87vJzQMJ1sfOpcZpbqR5Nok6oYM2M5shCnFnd6qkjxF3we3esOZYYn45zpJkeim6n9r
	 /BSI2H8Btbc6CAgfyfDNlB+VxZ3jKu3E0Z6Tjsup99f7zuLx7PXl2f9i/TlPNZtRcjCOE
	 XkE7IKDz0L16+eNV2ImEZJ9fJx/1u466Q0jmFs2YhluGZrO23+75MjWsSQ4ymJ03Idnzp
	 gIRh/nAb1ZBHLlcOSNuZ6gbW2Se9sar45y7kvwT7b/vfY+jePFyKAiR5vEYb0sZz2jx4V
	 eZdTXg8rcGhRj+39M1ZNYTFl0T1wTtPHT3H0GqG/yCk/zkUOpnWnbvyimi3caeXX1Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000643;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0ya7kc41mYThpDE6kGtF+qwtq82R5LEiViPzvnvls0Y=;
	b=t8+jjqvl5XxVhMfRUlPByD67AG19/W+KALlFZAufekxVGolZoAwncTiOfAPak/0nTcpL
	 5lcmf/EAmOoX9IAzpnZcxS8tiiTiZxZSBQLE7Ccq6qGV9QizJLf0MCZQnl6dwvcDvwBty
	 ZdHy0hfOY526YWuB3vBFWK1/jjMqlm2GhhzDY/KXJmSSeaGmf39Tm3C5PLFOTMwHsw6K6
	 RMuNmDELSDW8lxwo0KdBUw390iHfvY68N6GcVECKdu/wiiyeL54x1CBxBtDdQLhzlJVSs
	 ttv52gRcE7G3xy5jYrr6FrJ32H0RTQIW6I7UPnwlxdK52nSIVuifAYQvUInojlLF0OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBF07NGP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 091C4606A31C;
	Mon, 30 Nov 2026 01:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBF07NGP
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E90341F00896;
	Mon, 30 Nov 2026 01:04:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796000642;
	bh=0ya7kc41mYThpDE6kGtF+qwtq82R5LEiViPzvnvls0Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KBF07NGPghm3ewubjUSnkeDxM6BOHLO3Wu1iLpl+LGEbr6OVo9eR6xDbql6x2j/u0
	 A1as3uwHmA8eFpKap/SqNSn7eGCoJDJ7IpvT3lZb9w2XAGw3d6YDiRxaNvnjxEAilc
	 o0ieC3opEl/3DD9uJEY8mHEoj/LQzlJdykH0sRtEXX1j0DsZ8glApH1559vDTTME3r
	 LuwFZPNGwd8/pedLvSaqYtBZEGb697tKvjc/8HLo8N2/oykaIlDm89DlklvfE3uOGb
	 UFdvTc4w77hy+XVBmHWKnSyKcsZQc9mBZ5sti7kG72ybJNdNgC2A/fGWG7WqsmhRGg
	 131RQMWPpk/+g==
Date: Mon, 30 Nov 2026 03:03:58 +0200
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
Message-ID: <awzLfoBjOrymaUmx@kernel.org>
References: <20261128215621.2253928-1-jarkko@kernel.org>
 <20261129232320.GC2118@sol>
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
In-Reply-To: <20261129232320.GC2118@sol>

On Sun, Nov 29, 2026 at 03:23:20PM -0800, Eric Biggers wrote:
> On Sat, Nov 28, 2026 at 11:56:02PM +0200, Jarkko Sakkinen wrote:
> > OVERVIEW
> > ========
> > 
> > Extend TPM 2.0 trusted keys to load ASN.1 TPMKey [1] asymmetric keys
> > (OID_TPMLoadableKey, 2.23.133.10.1.3) for RSA (2048/3072/4096) and ECC
> > (NIST P-256/P-384/P-521), and expose keyctl pkey-operations directly on
> > key_type_trusted. In addition, extend TPMKey support to derive a
> > transient TCG H-2 NIST P-256 primary key on the fly for 0x40 permanent
> > hierarchy handles (such as TPM2_RH_OWNER).
> > 
> > This allows provisioning an asymmetric key whose private portion stays
> > sealed to the TPM rather than sitting in plaintext on disk or in kernel
> > memory, while letting privileged setup load the blob into a keyring and
> > grant signing or decryption access via KEYCTL_PKEY_* without exposing
> > /dev/tpm0, /dev/tpmrm0, or a userspace PKCS#11 stack. For example, a
> > UEFI Secure Boot Machine Owner Key (MOK) used for local module signing
> > can have its X.509 certificate enrolled into MokList while its private
> > key is wrapped into an OID_TPMLoadableKey blob and shredded from disk;
> > network daemons such as iwd can similarly authenticate with TPM-bound
> > client keys.
> 
> Though patch 2 is nice, the feature patches 8-18 seem to add a lot of
> unprivileged attack surface.  Unprivileged processes will be able to do
> add_key("trusted", ...), then KEYCTL_PKEY_* to do expensive TPM
> operations or attack the new ASN.1 and TPMT_PUBLIC parsers.

I don't mind restricting these. It's just that I neither found any cap
check from the pre-existing trusted keys either. Except in pcrlock().

> 
> At the very least CONFIG_TRUSTED_KEYS_ASYMMETRIC needs to be default n,
> just like CONFIG_ASYMMETRIC_KEY_PKEY.

I'm open to that but I don't think that the wider problem is just
asymmetric keys.

> 
> But the motivation (over using the existing /dev/tpm*) seems suspect.
> Is anyone actually planning to use this, and if so, why?  And why does
> the entire flow including add_key() need to be usable by an unprivileged
> user, and even support things like public key operations that do not
> need the TPM at all?

I do see benefits for daemons that use keyring for certificate logins
and MOK keys. Remains to be seen and however it is, it is fine by me.
This is still very reusable code.

Uninvestigated and possibly wrong but it is at least within odds that
tpm2-sessions and lockdown-hibernate could be bended also to use trusted
key instances instead of ad-hoc protocol code.

Patch 1 and 2 can be applied regardless of how this goes.

> 
> - Eric


Br, Jarkko
