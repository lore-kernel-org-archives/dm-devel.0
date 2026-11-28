Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795904871;
	b=e4zGX1RSaptVC5tGqM3zeJ6ajr+nB9dlA/8lRcGJWnhvgwlhS+uYWK/mhtvrz6RDtahR
	 2iETxa2YBcjiwjZvbS1OZIxBDUI599GtCDeI8pXfQofg26Tt/7DA9y9MKSmG1OnrdMHUf
	 AlY2Mnn7xwSrtdaiZMM2+02ppjQRSQVulUzW+pGCYFmKQKSwZc8e8qfvoCvRlH/NNldRM
	 37xar4sgFHGl1mr1rTpw1GwJonfDau7dszBRDehDqwU3BQ60qjIcP0HN9ggZFmeyt0LPp
	 JiG8WT2ZG75FDwi+98n/2PqoIl56nM6WYAanSALGVblCkeeBB4udsxftXnCSjKL0MiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795904871;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=uMrS59ooweCxa6wUgns6svEsNnhwhrEu/jhOXAnQABw=;
	b=4zEh4ylX3KLw6bCAp+fkqyH7n+8htB7McnuAlpnhtLU+tDgKLCv2zQ1QRixQIWuX5y5U
	 jDQvzykTyUOO8DHEYOxZoGU4HLtA3j5ca2fKk3VKkYSKxMjpMCuKCUbwWGYiYqNG+bOe9
	 IDQ/HFu4oeSCCZJZSt4KeB0X8IHtDwMJF/pikixFcME1YZbeHF7OkFx4d6QVLwMDPsenM
	 Xe9MJTGClj+c2mBw94KEUwJp8sSlx8KgC2smYcpLcgNpPfreln2z7ZbPsWgML0HDLT8Hl
	 3yQJaHaTahAX0/7nwKkI7Wg5PbeTyuSP7ZKp3/c618849Pz880AuiGWlxWFb1xhsbmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+71c5oE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2FA3A606A31C;
	Sat, 28 Nov 2026 22:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+71c5oE
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1F76F1F000C1;
	Sat, 28 Nov 2026 22:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795904870;
	bh=uMrS59ooweCxa6wUgns6svEsNnhwhrEu/jhOXAnQABw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F+71c5oEt1Bm4EIFwKzDB7qrAy11R8yVKxd/5Lc//h/f2kGaDWQX8SKVzv4797JjZ
	 GVdlKLWwR0ZmMmStZh83sL1Cql7rqnGGmvEdbM34x29rUPkjcXctT7j2AgwcmNLsCH
	 pNE1Yrtuob69IOQ4Sw0FCAgmWCJBfHFGI8e9F8GMmPt9GJPGEuh54QWqgjFAfbdr1m
	 VoSnGnANpdNxjJAvqj9C+DpLLCs8wZEVC9HvcWcO9RT3NqPmAY1lpMhBfjEW/86tYL
	 3sINwMiCU2vUFXntjzmBTP9+ZcAG0V39rUqF8R6jxw1AqX5IVzyVB3LUw7PBt/HjlK
	 w1LEgJjdGpN8A==
Date: Sun, 29 Nov 2026 00:27:46 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: dm-devel@lists.linux.dev, linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Alasdair Kergon <agk@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	David Laight <david.laight.linux@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Eric Biggers <ebiggers@kernel.org>,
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
Message-ID: <awtVYt_0qo4iGfX4@kernel.org>
References: <20261128215621.2253928-1-jarkko@kernel.org>
 <awtQqHzcYX8pyFQ0@kernel.org>
 <awtUK1n3CEbQewry@kernel.org>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <awtUK1n3CEbQewry@kernel.org>

On Sun, Nov 29, 2026 at 12:22:39AM +0200, Jarkko Sakkinen wrote:
> On Sun, Nov 29, 2026 at 12:07:40AM +0200, Jarkko Sakkinen wrote:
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
> > > 
> > > Earlier iterations ([2], [3]) added a separate subtype under
> > > key_type_asymmetric. Instead, factor public-key keyctl dispatch behind
> > > CONFIG_KEYCTL_PKEY and wire optional asymmetric callbacks onto
> > > key_type_trusted, reusing trusted-key backend selection, authorization
> > > options, and TPM2 HMAC bus sessions without enabling software asymmetric
> > > private-key operations (CONFIG_ASYMMETRIC_KEY_PKEY). Prerequisite
> > > tpm2-sessions and tpm-buf cleanups from [4] are folded in.
> > > 
> > > [1] https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html
> > > [2] https://lore.kernel.org/linux-integrity/20240520184727.22038-1-jarkko@kernel.org/
> > > [3] https://lore.kernel.org/all/20200518172704.29608-1-prestwoj@gmail.com/
> > > [4] https://lore.kernel.org/linux-integrity/20261116005105.1573016-1-jarkko@kernel.org/
> > > 
> > > CHANGES
> > > =======
> > > 
> > > v6:
> > > - docs: Move asymmetric trusted-key documentation into modular
> > >   kernel-doc sections and struct/callback comments in
> > >   include/keys/trusted-type.h, include/keys/trusted_tpm.h,
> > >   trusted_core.c, and trusted_tpm2.c, including a UEFI Secure Boot MOK
> > >   provisioning and signing example, and include them from
> > >   Documentation/security/keys/trusted-encrypted.rst.
> > > - Describe motivation and add base-commit metadata.
> > > 
> > > v5:
> > > - tpm / trusted: Fold in the tpm2-sessions and fallible tpm_buf_read*()
> > >   patches [4] (adding Jonathan McDowell's Reviewed-by to "tpm2-sessions:
> > >   Drop TPM2_NAME_SIZE"), resolve handle names with tpm2_read_public(),
> > >   and replace the custom tpm2_read_*() / tpm2_skip_bytes() helpers with
> > >   tpm_buf_read_u{16,32}() in tpm2_asym_parse_*_public().
> > > - trusted: Split "KEYS: trusted: Add asymmetric key support for TPM2"
> > >   into a framework patch ("KEYS: trusted: Add asymmetric key
> > >   operations", adding optional asym_* callbacks on struct
> > >   trusted_key_ops and HAVE_TRUSTED_KEYS_ASYMMETRIC) and the TPM2 backend
> > >   patch.
> > > - trusted: Move "KEYS: trusted: Validate public_len before reading key
> > >   attributes" to patch 01/18 and add the Fixes tag for e5fb5d2c5a03.
> > > 
> > > v4:
> > > - KEYS: Turn CONFIG_KEYCTL_PKEY into a hidden helper symbol selected per
> > >   subsystem: add off-by-default CONFIG_ASYMMETRIC_KEY_PKEY for software
> > >   asymmetric keys, and switch TURRIS_SIGNING_KEY,
> > >   TURRIS_OMNIA_MCU_KEYCTL, and TURRIS_MOX_RWTM_KEYCTL from
> > >   CONFIG_ASYMMETRIC_KEY_TYPE to CONFIG_KEYCTL_PKEY (remaining default y).
> > > - trusted: Default CONFIG_TRUSTED_KEYS_ASYMMETRIC to y and select
> > >   CONFIG_KEYCTL_PKEY.
> > > - trusted: Split "KEYS: trusted: Factor out TPM2 blob loading" into
> > >   separate patches for public_len bounds checking, the private backend
> > >   pointer in trusted_key_payload, and TPM2 blob loading.
> > > 
> > > v3:
> > > - KEYS: Move CONFIG_KEYCTL_PKEY factoring to the beginning of the series
> > >   and make it an off-by-default prompt instead of selecting it from
> > >   CONFIG_ASYMMETRIC_KEY_TYPE.
> > > - trusted: Make CONFIG_TRUSTED_KEYS_ASYMMETRIC depend on
> > >   CONFIG_KEYCTL_PKEY instead of selecting it.
> > > - trusted: Use unsigned int instead of u16 for data_len and min_len in
> > >   tpm2_unseal_cmd().
> > > - asn1: The reason for not supporting implicit tags was that it follows
> > >   what other functions do in asn1_encoder.c, and is that way coherent.
> > > 
> > > v2:
> > > - lib/asn1_encoder: Remove unreachable !bytes_len branch in
> > >   asn1_encode_integer_bytes().
> > > - tpm: Bounds-check ECC coordinates, defer state updates until after
> > >   validation, and verify subsequent TPM2_RH_NULL primaries against
> > >   chip->null_key_name in tpm2_parse_create_primary().
> > > - trusted: Reject trailing or truncated TPM2B bytes in tpm2_key_decode() so
> > >   tpm2_load_cmd() and tpm2_asym_load() pass the same blob length.
> > > - trusted: Avoid 32-bit param_size wraparound in tpm2_asym_rsa_decrypt()
> > >   and tpm2_asym_parse_signature().
> > > 
> > > VERSIONS
> > > ========
> > > 
> > > v5: https://lore.kernel.org/keyrings/20261127055602.2357884-1-jarkko@kernel.org/
> > > v4: https://lore.kernel.org/keyrings/20261126205021.2200819-1-jarkko@kernel.org/
> > > v3: https://lore.kernel.org/keyrings/20261125180616.1854753-1-jarkko@kernel.org/
> > > v2: https://lore.kernel.org/keyrings/20261124194043.1651679-1-jarkko@kernel.org/
> > > v1: https://lore.kernel.org/keyrings/20261124120044.1481752-1-jarkko@kernel.org/
> > > 
> > > Cc: dm-devel@lists.linux.dev
> > > Cc: keyrings@vger.kernel.org
> > > Cc: linux-crypto@vger.kernel.org
> > > Cc: linux-doc@vger.kernel.org
> > > Cc: linux-integrity@vger.kernel.org
> > > Cc: linux-kernel@vger.kernel.org
> > > Cc: linux-security-module@vger.kernel.org
> > > Cc: Ahmad Fatoum <a.fatoum@pengutronix.de>
> > > Cc: Alasdair Kergon <agk@redhat.com>
> > > Cc: Andrew Morton <akpm@linux-foundation.org>
> > > Cc: Benjamin Marzinski <bmarzins@redhat.com>
> > > Cc: David Gstir <david@sigma-star.at>
> > > Cc: David Howells <dhowells@redhat.com>
> > > Cc: David Laight <david.laight.linux@gmail.com>
> > > Cc: "David S. Miller" <davem@davemloft.net>
> > > Cc: David Woodhouse <dwmw2@infradead.org>
> > > Cc: Eric Biggers <ebiggers@kernel.org>
> > > Cc: Herbert Xu <herbert@gondor.apana.org.au>
> > > Cc: Ignat Korchagin <ignat@linux.win>
> > > Cc: James Bottomley <James.Bottomley@HansenPartnership.com>
> > > Cc: James Morris <jmorris@namei.org>
> > > Cc: James Prestwood <prestwoj@gmail.com>
> > > Cc: Jarkko Sakkinen <jarkko@kernel.org>
> > > Cc: Jason Gunthorpe <jgg@ziepe.ca>
> > > Cc: Jonathan Corbet <corbet@lwn.net>
> > > Cc: Jonathan McDowell <noodles@meta.com>
> > > Cc: Lukas Wunner <lukas@wunner.de>
> > > Cc: Marek Behún <kabel@kernel.org>
> > > Cc: Mike Snitzer <snitzer@kernel.org>
> > > Cc: Mikulas Patocka <mpatocka@redhat.com>
> > > Cc: Mimi Zohar <zohar@linux.ibm.com>
> > > Cc: Paul Moore <paul@paul-moore.com>
> > > Cc: Peter Huewe <peterhuewe@gmx.de>
> > > Cc: Randy Dunlap <rdunlap@infradead.org>
> > > Cc: "Serge E. Hallyn" <serge@hallyn.com>
> > > Cc: Shuah Khan <skhan@linuxfoundation.org>
> > > Cc: Sumit Garg <sumit.garg@kernel.org>
> > > 
> > > Jarkko Sakkinen (18):
> > >   KEYS: trusted: Validate public_len before reading key attributes
> > >   KEYS: Factor out KEYCTL_PKEY
> > >   tpm2-sessions: Drop TPM2_NAME_SIZE
> > >   KEYS: trusted: Open code tpm2_buf_append_auth()
> > >   KEYS: trusted: Remove dead branch from tpm2_unseal_cmd
> > >   tpm2-sessions: Re-orchestrate tpm2_read_public() use
> > >   tpm-buf: Make tpm_buf_read*() fallible
> > >   KEYS: trusted: Allow ASN.1 TPM2 sealed data shorter than MIN_KEY_SIZE
> > >   lib/asn1_encoder: Add asn1_encode_integer_bytes()
> > >   tpm: Export tpm2_create_primary()
> > >   tpm: Add persistent hierarchies to tpm2_create_primary()
> > >   KEYS: trusted: Extend TPMKey support
> > >   KEYS: trusted: Reject zero-length keys in symmetric consumers
> > >   KEYS: trusted: Add private backend data to trusted_key_payload
> > >   KEYS: trusted: Factor out TPM2 blob loading
> > >   KEYS: trusted: Add asymmetric key operations
> > >   KEYS: trusted: Add asymmetric key support for TPM2
> > >   docs: trusted-encrypted: Document asymmetric trusted keys
> > > 
> > >  .../security/keys/trusted-encrypted.rst       |   77 +-
> > >  crypto/af_alg.c                               |    2 +
> > >  crypto/asymmetric_keys/Kconfig                |   11 +
> > >  crypto/asymmetric_keys/asymmetric_keys.h      |    2 +
> > >  crypto/asymmetric_keys/asymmetric_type.c      |    4 +
> > >  drivers/char/tpm/Kconfig                      |    2 +-
> > >  drivers/char/tpm/tpm-buf.c                    |   56 +-
> > >  drivers/char/tpm/tpm-sysfs.c                  |    2 +-
> > >  drivers/char/tpm/tpm2-cmd.c                   |    9 +-
> > >  drivers/char/tpm/tpm2-sessions.c              |  523 +++---
> > >  drivers/firmware/Kconfig                      |    1 -
> > >  drivers/md/dm-crypt.c                         |    2 +-
> > >  drivers/platform/cznic/Kconfig                |    3 +-
> > >  include/keys/trusted-type.h                   |   67 +-
> > >  include/keys/trusted_tpm.h                    |   45 +-
> > >  include/linux/asn1_encoder.h                  |    3 +
> > >  include/linux/tpm.h                           |   20 +-
> > >  include/linux/tpm_buf.h                       |    6 +-
> > >  include/linux/tpm_command.h                   |   13 +
> > >  lib/asn1_encoder.c                            |   56 +
> > >  security/keys/Kconfig                         |    3 +
> > >  security/keys/Makefile                        |    2 +-
> > >  .../keys/encrypted-keys/masterkey_trusted.c   |    5 +
> > >  security/keys/internal.h                      |    2 +-
> > >  security/keys/keyctl.c                        |    2 +-
> > >  security/keys/trusted-keys/Kconfig            |   15 +
> > >  security/keys/trusted-keys/tpm2key.asn1       |   19 +
> > >  security/keys/trusted-keys/trusted_core.c     |  141 +-
> > >  security/keys/trusted-keys/trusted_tpm1.c     |   24 +
> > >  security/keys/trusted-keys/trusted_tpm2.c     | 1467 +++++++++++++++--
> > >  30 files changed, 2159 insertions(+), 425 deletions(-)
> > > 
> > > 
> > > base-commit: 822ba3a89c7896b26e4beb70e2ebffb881924dfe
> > > prerequisite-patch-id: 6b9f0c26cb5c2290d5a2a78c18ccf225b09a6bbb
> > > prerequisite-patch-id: 0f71199bbbbaf9fe1fa82afb1926b452c493532e
> > > prerequisite-patch-id: 97be79eb77addef7282d5cb9966c4208cf0e965e
> > > prerequisite-patch-id: 4517a290b914c1a79717aece49041479eca4b399
> > > prerequisite-patch-id: 0b49963321abe30437c8e82ffd64fa235c9746bd
> > > --
> > > 2.47.3
> > > 
> > 
> > As feature this is larger than userland containers :-) That's about 2000
> > LOC. Both span history from around 2020 work by others than me (credits
> > due, credits given).
> 
> And you would not have to fetch far from this (mainly policy commands)
> to allow deviceless TPM usage in some of the use cases of Linux.

Fully passed (again) Sashiko review:

https://sashiko.dev/#/patchset/20261128215621.2253928-1-jarkko%40kernel.org

Br, Jarkko
