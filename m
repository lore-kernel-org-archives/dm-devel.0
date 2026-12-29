Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549107;
	b=lzPBWRYmKINVtxSUq/LaaITqg+Z8IX0zIdaK5W9kJFsaPp29Omkvx4vkZyxVv9DfiYzA
	 ao/VP/i+UrdYmvjk1QK9SNaWnjzMuP+z2wZviBzheZn0ktqJw7BbxCKew1sJNCpnbUa/D
	 KH7AL2KtACn9UbtVaknoZp/ym2Ral5z2lhAkZ6CZOM1vi8HVwoN321ZuLYqqMe9mRooaR
	 pHV9QDD9LKeGiS2GumPppMqPSPwpk00rOTl9Wf1yHb8SxbCap/ennm3oDjUUi0C4qAg1s
	 FzE7fa1oPSTnx+R17iWJLykHXYeNci9Exj8B9ST+yUUKz1BdfVVcRezxxpSnz5pGVoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549107;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RxSpvJ711i8UqfTP4JkNKQjf7TQ4o+k0rxYMFwEldjQ=;
	b=1SrYaFDfDfjKD5zUb35J7NMyB6zfSSBt6IExA0eP16Ez1M9OIvJbBPZlPAH2aVoDP3nC
	 LchK4hZHDvBd7nO9WLxa9zXoYIB7T1CM3stOGLPQzdvt39w0s3m40cN/musdAdpO50E6Z
	 RIYjXcGdSda7UHiLQx78Hipog0G+sA/ClIq/3ujsCPNAIbZtyEw+gBUnN2RoSZmR1+QPI
	 Z6/aFzW8rq1qbcW7UTTM2aevSfNB9iwppSZll3QmrjLdk+kFGOAtWQpdbtCpp6gcHF2Z4
	 hL4Z8mCPMtDmbyUORogZToeNtU28Ge8Ugy/mBAlOFFnOnZh0pHifvGF+j5y4creUjsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgPN7Upe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C93606A31F;
	Tue, 29 Dec 2026 12:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgPN7Upe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 995E21F000DA;
	Tue, 29 Dec 2026 12:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549106;
	bh=RxSpvJ711i8UqfTP4JkNKQjf7TQ4o+k0rxYMFwEldjQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DgPN7UpeEfOCG6AG6oOYKgYTw2nX2eDZutyxzYz4PaYE1U7E89p4zvTlguRF11Loi
	 h73k+EmQxphQMdwSNq6AsLVdVPMki5OxdqfFkXfVV2/cADhq5PRTkmZqe7FSrXObu8
	 kMnZLAHLcZ7CZ1WVFheuNrTjr1oBIrGJyDdOJHsLa0mJ9pT73YHgvM6Xjq0fO4ctPW
	 4zNbox08KUN9q/E0d6IFloErQknxWpqfr55PfvBfN36vHE4hfmxxOWITrCm50UHcEi
	 FknHYWL0VhH6Sl+ZK2cXYNsG4q6qE+SKBo0zwgNHhbqS89dEFUZJEbtg0QFTAvYaPU
	 gI0LVk5sPvN0g==
Message-ID: <sashiko-outbox-291549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] selftests: update dm-verity keyring to account
 for mod unload
Reply-To: sashiko-reviews@lists.linux.dev
To: luca.boccassi@gmail.com
Cc: keyrings@vger.kernel.org, brauner@kernel.org, dm-devel@lists.linux.dev
In-Reply-To: <20261229124831.1309521-2-luca.boccassi@gmail.com>
References: <20261229124831.1309521-1-luca.boccassi@gmail.com>
 <20261229124831.1309521-2-luca.boccassi@gmail.com>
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
Date: Tue, 29 Dec 2026 12:58:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/dm-verity: CLI split drops sealed-empty tests from
  default runs
- [Low] selftests/dm-verity: main() runs sealed reload check after
  unsealed failure
--

commit 64b983727b43309427f8d56a734f60c443303008
Author: Luca Boccassi <luca.boccassi@gmail.com>

selftests: update dm-verity keyring to account for mod unload

This commit updates test-dm-verity-keyring.sh to split the unsealed
provisioning and sealed-empty test modes across separate runs, require a
fresh boot, and verify keyring persistence across dm_verity module reloads.

> diff --git a/tools/testing/selftests/dm-verity/test-dm-verity-keyring.sh =
b/tools/testing/selftests/dm-verity/test-dm-verity-keyring.sh
> index 1f9601ef22f85..0d5cba43932ca 100755
> --- a/tools/testing/selftests/dm-verity/test-dm-verity-keyring.sh
> +++ b/tools/testing/selftests/dm-verity/test-dm-verity-keyring.sh

[ ... ]

> @@ -855,6 +843,38 @@ main() {

[ ... ]

> +main() {

[ ... ]

> +    case "${1:-}" in
> +        "") test_provisioning || rc=3D1 ;;
> +        sealed) test_sealed_empty || rc=3D1 ;;
> +        *) die "Usage: $0 [sealed]" ;;
> +    esac

[Severity: Low]
Does gating test_sealed_empty() behind the "sealed" argument silently drop
the keyring_unsealed=3D0 tests from automated kselftest runs?

tools/testing/selftests/dm-verity/Makefile runs test-dm-verity-keyring.sh
with no arguments via TEST_PROGS, so make run_tests no longer executes
test_keyring_sealed_by_default() or test_keyring_inactive_when_empty()
while still reporting pass.

Also, the commit message body is empty and does not mention this argument
split, the fresh-boot requirement, or that the script now skips when
dm_verity or its keyring is already present.

> +
> +    deactivate_verity_device
> +    old_id=3D$(cat "$WORK_DIR/keyring_id")
> +    keys=3D$(keyctl rlist -10) || die "Failed to read sealed keyring"
> +    load_dm_verity_module 1 1
> +    [ "$(cat "$WORK_DIR/keyring_id")" =3D "$old_id" ] || die "Sealed key=
ring replaced"

[Severity: Low]
Should this reload persistence check be skipped when test_provisioning()
fails before sealing the keyring?

In test_multiple_keys(), upload_named_key() returns 1 on error before
seal_keyring() runs, leaving the .dm-verity keyring unsealed.

load_dm_verity_module() then unloads dm_verity, which discards the unsealed
keyring and allocates a new keyring_id on reload.  This check then aborts
with "Sealed keyring replaced" and skips the summary, masking the original
upload failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229124831.1309=
521-1-luca.boccassi@gmail.com?part=3D2
